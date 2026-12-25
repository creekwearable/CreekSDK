import UIKit
import CreekSDK

final class HealthSyncViewController: UIViewController {
   private let sdk = CreekInterFace.instance
   private let kind = UISegmentedControl(items: ["Effort", "Recovery"])
   private let startDate = UIDatePicker()
   private let endDate = UIDatePicker()
   private let output = UITextView()
   private let recovery = UILabel()
   private let syncButton = UIButton(type: .system)

   override func viewDidLoad() {
      super.viewDidLoad()
      title = "Effort / Recovery"
      view.backgroundColor = .systemBackground
      kind.selectedSegmentIndex = 0
      func dateRow(_ title: String, _ picker: UIDatePicker) -> UIStackView {
         let label = UILabel()
         label.text = title
         picker.datePickerMode = .date
         picker.locale = Locale(identifier: "en_US")
         picker.accessibilityLabel = title
         if #available(iOS 13.4, *) {
            picker.preferredDatePickerStyle = .compact
         } else {
            picker.heightAnchor.constraint(equalToConstant: 100).isActive = true
         }
         let row = UIStackView(arrangedSubviews: [label, picker])
         row.alignment = .center
         row.distribution = .equalSpacing
         if #unavailable(iOS 13.4) { row.axis = .vertical }
         return row
      }
      startDate.addTarget(self, action: #selector(startDateChanged), for: .valueChanged)
      startDateChanged()
      recovery.text = "Recovery · Waiting for raw data"
      recovery.font = .preferredFont(forTextStyle: .footnote)
      recovery.numberOfLines = 0
      func button(_ title: String, _ action: Selector, _ button: UIButton = UIButton(type: .system)) -> UIButton {
         button.setTitle(title, for: .normal)
         button.addTarget(self, action: action, for: .touchUpInside)
         return button
      }
      let actions = UIStackView(arrangedSubviews: [
         button("Query", #selector(query)), button("Pending", #selector(pending)),
         button("Mark Uploaded", #selector(markUploaded))
      ])
      actions.distribution = .equalSpacing
      output.isEditable = false
      output.font = .monospacedSystemFont(ofSize: 13, weight: .regular)
      let stack = UIStackView(arrangedSubviews: [
         kind, button("Sync Selected Data", #selector(syncHealth), syncButton), recovery,
         dateRow("Start Date", startDate), dateRow("End Date", endDate), actions, output
      ])
      stack.axis = .vertical
      stack.spacing = 8
      view.addSubview(stack)
      stack.translatesAutoresizingMaskIntoConstraints = false
      NSLayoutConstraint.activate([
         stack.leadingAnchor.constraint(equalTo: view.layoutMarginsGuide.leadingAnchor),
         stack.trailingAnchor.constraint(equalTo: view.layoutMarginsGuide.trailingAnchor),
         stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
         stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -8)
      ])
   }

   override func viewWillAppear(_ animated: Bool) {
      super.viewWillAppear(animated)
      sdk.recoveryRawdataListen { [weak self] frames in
         self?.recovery.text = "Recovery · \(frames.count) frames · \(frames.reduce(0) { $0 + $1.count }) bytes"
      }
   }

   override func viewDidDisappear(_ animated: Bool) {
      super.viewDidDisappear(animated)
      sdk.recoveryRawdataListen(listen: nil)
   }

   @objc private func syncHealth() {
      syncButton.isEnabled = false
      output.text = "Syncing…"
      let progress: progressBase = { [weak self] n in self?.output.text = "Sync progress \(n)%" }
      let done = { [weak self] (message: String) in
         self?.syncButton.isEnabled = true
         self?.output.text = message
      }
      let type: sync_type = kind.selectedSegmentIndex == 0 ? .syncEffort : .syncRecoverRawdata
      sdk.syncHealthType(type: type, syncTriggerType: .healthSyncTriggerAppManual,
                         syncProgress: progress, syncSuccess: { done("Sync complete") },
                         syncFailure: { done("Sync failed") })
   }

   @objc private func startDateChanged() {
      let minimum = Calendar.current.startOfDay(for: startDate.date)
      endDate.minimumDate = minimum
      if endDate.date < minimum { endDate.setDate(minimum, animated: false) }
   }

   @objc private func query() {
      let format = DateFormatter()
      format.locale = Locale(identifier: "en_US_POSIX")
      format.dateFormat = "yyyy-MM-dd"
      sdk.getEffortTimeData(startTime: format.string(from: startDate.date),
                            endTime: format.string(from: endDate.date)) { [weak self] in
         self?.showEffort($0)
      }
   }

   @objc private func pending() {
      sdk.getEffortUploadStatus { [weak self] in self?.showEffort($0) }
   }

   private func showEffort(_ result: BaseModel<[CreekEffortModel]>) {
      let encoder = JSONEncoder()
      encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
      guard let rows = result.data, let data = try? encoder.encode(rows) else {
         output.text = result.msg ?? "Query failed"
         return
      }
      output.text = "Effort records · \(rows.count)\n" + String(decoding: data, as: UTF8.self)
   }

   @objc private func markUploaded() {
      let alert = UIAlertController(title: "Mark all effort records as uploaded?", message: "This only updates the current user’s local records. No data will be uploaded.", preferredStyle: .alert)
      alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
      alert.addAction(UIAlertAction(title: "Confirm", style: .destructive) { [weak self] _ in
         self?.sdk.updateDBUploadStatus(.effort)
         self?.output.text = "Update requested. Tap Pending to check the remaining records."
      })
      present(alert, animated: true)
   }
}
