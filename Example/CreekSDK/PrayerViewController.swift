import UIKit
import CreekSDK

/// Small native test page. Location is fixed; no search or location permissions.
final class PrayerViewController: CreekBaseViewController {
   private let location = PrayerLocation.coordinates(
      latitude: 33.58831, longitude: -7.61138, countryCode: "MA", name: "Casablanca", altitude: 27)
   private let output = UITextView()
   private var buttons: [UIButton] = []
   private var sendButton: UIButton!
   private var snapshot: CreekPrayerResult?
   private let reminder = UISwitch()
   private var busy = false
   private var requestToken = UUID()

   override func viewDidLoad() {
      super.viewDidLoad()
      title = "Prayer demo"
      view.backgroundColor = .systemBackground
      let label = UILabel()
      label.numberOfLines = 0
      label.text = "Casablanca, MA\n33.58831, -7.61138 · altitude 27 m\nFixed location. Read times before sending."
      let stack = UIStackView()
      stack.axis = .vertical
      stack.spacing = 8
      stack.addArrangedSubview(label)
      addButton("Load Prayer Settings", action: #selector(loadConfiguration), to: stack)
      addButton("Save Automatic Settings", action: #selector(saveAutomatic), to: stack)
      addButton("Save Morocco / Hanafi Settings", action: #selector(saveManual), to: stack)
      addButton("Read 7 Days of Prayer Times", action: #selector(readTimes), to: stack)
      sendButton = addButton("Send Prayer Times to Watch", action: #selector(sendTimes), to: stack)
      let read = UIButton(type: .system)
      read.setTitle("Read Prayer Reminder Switch", for: .normal)
      read.addTarget(self, action: #selector(readReminder), for: .touchUpInside)
      buttons.append(read)
      reminder.isHidden = true
      reminder.addTarget(self, action: #selector(changeReminder), for: .valueChanged)
      let controls = UIStackView(arrangedSubviews: [read, reminder])
      controls.alignment = .center
      stack.addArrangedSubview(controls)
      output.isEditable = false
      output.font = .monospacedSystemFont(ofSize: 13, weight: .regular)
      output.textColor = .label
      stack.addArrangedSubview(output)
      view.addSubview(stack)
      stack.translatesAutoresizingMaskIntoConstraints = false
      NSLayoutConstraint.activate([
         stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
         stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
         stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
         stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),
         output.heightAnchor.constraint(greaterThanOrEqualToConstant: 120)
      ])
      updateButtons()
      loadConfiguration()
   }

   @discardableResult
   private func addButton(_ title: String, action: Selector, to stack: UIStackView) -> UIButton {
      let button = UIButton(type: .system)
      button.setTitle(title, for: .normal)
      button.titleLabel?.font = .systemFont(ofSize: 15)
      button.addTarget(self, action: action, for: .touchUpInside)
      buttons.append(button)
      stack.addArrangedSubview(button)
      return button
   }
   private func updateButtons() {
      buttons.forEach { $0.isEnabled = !busy }
      reminder.isEnabled = !busy
      sendButton?.isEnabled = !busy && snapshot != nil
   }
   private func begin(_ message: String) -> UUID {
      requestToken = UUID()
      let token = requestToken
      busy = true
      output.text = message
      updateButtons()
      // Legacy device callbacks may not arrive after disconnecting.
      DispatchQueue.main.asyncAfter(deadline: .now() + 60) { [weak self] in
         guard let self = self, self.busy, self.requestToken == token else { return }
         self.finish(token, "Request timed out. Check the connection and try again.")
      }
      return token
   }
   private func finish(_ token: UUID, _ message: String) {
      guard token == requestToken, busy else { return }
      busy = false
      output.text = message
      updateButtons()
   }
   private func describe(_ configuration: CreekPrayerConfiguration) -> String {
      "automatic: \(configuration.automatic)\nmethod: \(configuration.method.rawValue)\nasrRule: \(configuration.asrRule.rawValue)\nSettings persist after restart. In automatic mode, check the returned times for the rules used."
   }

   @objc private func loadConfiguration() {
      guard !busy else { return }
      let token = begin("Loading saved settings…")
      CreekInterFace.instance.getPrayerConfiguration { [weak self] config in
         guard let self = self else { return }
         self.finish(token, self.describe(config))
      } failure: { [weak self] _, message in self?.finish(token, message) }
   }
   @objc private func saveAutomatic() { save(CreekPrayerConfiguration()) }
   @objc private func saveManual() {
      save(CreekPrayerConfiguration(automatic: false, method: .morocco, asrRule: .hanafi))
   }
   private func save(_ config: CreekPrayerConfiguration) {
      guard !busy else { return }
      let token = begin("Saving settings…")
      CreekInterFace.instance.configurePrayer(config) { [weak self] in
         guard let self = self, self.busy, self.requestToken == token else { return }
         self.snapshot = nil
         self.finish(token, "Settings saved\n" + self.describe(config))
      } failure: { [weak self] _, message in self?.finish(token, message) }
   }
   @objc private func readTimes() {
      guard !busy else { return }
      snapshot = nil
      let token = begin("Loading 7 days of prayer times for Casablanca…")
      CreekInterFace.instance.getPrayerTimes(location: location) { [weak self] result in
         guard let self = self, self.busy, self.requestToken == token else { return }
         self.snapshot = result
         let config = result.configuration
         var lines = ["\(config.location.name) · \(config.location.timezoneId)",
                      "\(config.method.rawValue) / \(config.asrRule.rawValue)",
                      "Date Fajr Sunrise Dhuhr Asr Maghrib Isha"]
         for day in result.days {
            lines.append("\(day.date)\n\(day.fajr) \(day.sunrise) \(day.dhuhr) \(day.asr) \(day.maghrib) \(day.isha)\n\(day.source.rawValue) · UTC offset \(day.utcOffsetMinutes) min")
         }
         self.finish(token, lines.joined(separator: "\n\n"))
      } failure: { [weak self] _, message in self?.finish(token, message) }
   }
   private var connected: Bool {
      [.connect, .sync, .syncComplete].contains(CreekInterFace.instance.connectStatus)
   }
   @objc private func readReminder() {
      reminder.isHidden = true
      guard connected else { output.text = "Connect your watch first."; return }
      let token = begin("Checking watch features…")
      CreekInterFace.instance.getTable { [weak self] table in
         DispatchQueue.main.async {
            guard let self = self, self.busy, token == self.requestToken else { return }
            guard table.prayerRemindSwitch.isSupport else {
               self.finish(token, "This watch does not support changing prayer reminders.")
               return
            }
            CreekInterFace.instance.getPrayerSwitch { [weak self] reply in
               guard let self = self, self.busy, token == self.requestToken else { return }
               self.reminder.isOn = reply.switch
               self.reminder.isHidden = false
               self.finish(token, reply.switch ? "Prayer reminders are on." : "Prayer reminders are off.")
            } failure: { [weak self] _, message in self?.finish(token, message) }
         }
      } failure: { [weak self] _, message in
         DispatchQueue.main.async { self?.finish(token, message) }
      }
   }

   @objc private func changeReminder() {
      let enabled = reminder.isOn
      reminder.setOn(!enabled, animated: false)
      guard connected else { reminder.isHidden = true; output.text = "Connect your watch first."; return }
      let token = begin("Updating prayer reminders…")
      var command = protocol_prayer_switch_operate()
      command.switch = enabled
      CreekInterFace.instance.setPrayerSwitch(model: command) { [weak self] in
         guard let self = self, self.busy, token == self.requestToken else { return }
         self.reminder.setOn(enabled, animated: true)
         self.finish(token, enabled ? "Prayer reminders are on." : "Prayer reminders are off.")
      } failure: { [weak self] _, message in self?.finish(token, message) }
   }

   @objc private func sendTimes() {
      guard !busy, let result = snapshot else { return }
      guard connected else { output.text = "Connect your watch first. The loaded times are still available."; return }
      let token = begin("Checking watch features…")
      // Capability checks belong to the Demo, not the SDK setPrayer command.
      CreekInterFace.instance.getTable { [weak self] table in
         DispatchQueue.main.async {
            guard let self = self, self.busy, self.requestToken == token else { return }
            guard self.connected else { self.finish(token, "Connect your watch first."); return }
            guard table.prayerOnline.isSupport else {
               self.finish(token, "This watch does not support prayer times.")
               return
            }
            self.output.text = "Sending 7 days of prayer times…"
            CreekInterFace.instance.setPrayer(model: result.operate) { [weak self] in
               DispatchQueue.main.async { self?.finish(token, "Sent 7 days of prayer times to the watch.") }
            } failure: { [weak self] _, message in
               DispatchQueue.main.async { self?.finish(token, "Failed to send prayer times. \(message)") }
            }
         }
      } failure: { [weak self] _, message in
         DispatchQueue.main.async { self?.finish(token, "Could not read watch features. \(message)") }
      }
   }
}
