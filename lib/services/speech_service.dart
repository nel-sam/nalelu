import 'package:flutter/services.dart';

/// Says Japanese aloud with the device's own voice. The native side is in
/// AppDelegate.swift and MainActivity.kt.
class SpeechService {
  SpeechService._();

  static const _channel = MethodChannel('com.nrsdev.nalelu/speech');

  static Future<void> speak(String text) async {
    try {
      await _channel.invokeMethod<void>('speak', text);
    } on MissingPluginException {
      // No native side here, as on the web: the text is on screen.
    }
  }
}
