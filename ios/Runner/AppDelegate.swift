import AVFoundation
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let speech = AVSpeechSynthesizer()

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    let channel = FlutterMethodChannel(
      name: "com.nrsdev.nalelu/speech",
      binaryMessenger: engineBridge.applicationRegistrar.messenger())
    channel.setMethodCallHandler { [weak self] call, result in
      guard call.method == "speak", let text = call.arguments as? String else {
        result(FlutterMethodNotImplemented)
        return
      }
      self?.speak(text)
      result(nil)
    }
  }

  /// Says Japanese text with the device's voice, cutting off what it was saying.
  private func speak(_ text: String) {
    // Heard in silent mode too, and without stopping the learner's music.
    try? AVAudioSession.sharedInstance().setCategory(
      .playback, mode: .spokenAudio, options: .mixWithOthers)
    speech.stopSpeaking(at: .immediate)
    let utterance = AVSpeechUtterance(string: text)
    utterance.voice = AVSpeechSynthesisVoice(language: "ja-JP")
    speech.speak(utterance)
  }
}
