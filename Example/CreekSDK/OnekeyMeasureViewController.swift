import UIKit
import CreekSDK

final class OnekeyMeasureViewController: UIViewController {
   private let sdk = CreekInterFace.instance
   private let status = UILabel()
   private let output = UITextView()
   private let measure = UIButton(type: .system)
   private var measuring = false
   private var timeout = 90

   override func viewDidLoad() {
      super.viewDidLoad()
      title = "One-Tap Measurement"
      view.backgroundColor = .systemBackground
      status.text = "Reading measurement duration…"
      status.numberOfLines = 0
      measure.setTitle("Start Measurement", for: .normal)
      measure.addTarget(self, action: #selector(toggleMeasure), for: .touchUpInside)
      output.isEditable = false
      output.font = .monospacedSystemFont(ofSize: 15, weight: .regular)
      let stack = UIStackView(arrangedSubviews: [status, measure, output])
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
      measure.isEnabled = false
      sdk.getFirmware { [weak self] info in
         DispatchQueue.main.async { self?.configure(Int(info.onekeyMeasureTime)) }
      } failure: { [weak self] _, _ in
         DispatchQueue.main.async { self?.configure(0) }
      }
   }

   override func viewDidDisappear(_ animated: Bool) {
      super.viewDidDisappear(animated)
      if measuring { sdk.stopOnekeyMeasure(); finish("Measurement stopped") }
   }

   private func configure(_ seconds: Int) {
      timeout = seconds > 0 ? seconds : 90
      status.text = seconds > 0 ? "Watch duration · \(seconds) s" : "Default duration · 90 s"
      measure.isEnabled = true
   }

   @objc private func toggleMeasure() {
      if measuring {
         measure.isEnabled = false
         sdk.stopOnekeyMeasure { [weak self] in self?.finish("Measurement stopped") }
            failure: { [weak self] _, msg in self?.finish(msg) }
         return
      }
      measuring = true
      measure.setTitle("Stop Measurement", for: .normal)
      output.text = ""
      sdk.startOnekeyMeasure(timeout: timeout, success: { [weak self] reply in
         self?.finish(reply.measureStatus == .healthStatusResult ? "Measurement complete" : "Timed out. Showing the last valid reading.")
         self?.display(reply)
      }, failure: { [weak self] error in self?.finish(error.message) },
      abnormal: { [weak self] in self?.status.text = "Abnormal reading detected" },
      wearingNoStandard: { [weak self] in self?.status.text = "Check the fit of your watch." },
      onRemainingTime: { [weak self] seconds in self?.measure.setTitle("Stop · \(seconds) s left", for: .normal) },
      onResult: { [weak self] reply in self?.display(reply) })
   }

   private func display(_ reply: protocol_onekey_measure_inquire_reply) {
      output.text = """
      Heart rate  \(reply.heartrateValue) bpm
      Blood oxygen  \(reply.spo2Value)%
      HRV  \(reply.hrvValue)
      Stress  \(reply.stressValue)
      Respiratory rate  \(reply.breathtrateValue)
      Measurement status  \(reply.measureStatus)
      Alert status  \(reply.abnormalStatus)
      """
   }

   private func finish(_ message: String) {
      measuring = false
      measure.isEnabled = true
      measure.setTitle("Start Measurement", for: .normal)
      status.text = message
   }
}
