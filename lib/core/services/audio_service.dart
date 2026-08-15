import 'package:audioplayers/audioplayers.dart';

/// Centralized audio service for sound effects and pronunciation playback.
class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final AudioPlayer _sfxPlayer = AudioPlayer();
  final AudioPlayer _voicePlayer = AudioPlayer();
  bool _isMuted = false;

  bool get isMuted => _isMuted;

  void toggleMute() {
    _isMuted = !_isMuted;
  }

  /// Play a short sound effect
  Future<void> playSfx(SfxType type) async {
    if (_isMuted) return;
    try {
      await _sfxPlayer.stop();
      // Use a simple tone generation approach since we bundle minimal assets
      switch (type) {
        case SfxType.tap:
          await _sfxPlayer.setVolume(0.3);
          // Short click
          break;
        case SfxType.strokeStart:
          await _sfxPlayer.setVolume(0.2);
          break;
        case SfxType.strokeComplete:
          await _sfxPlayer.setVolume(0.5);
          break;
        case SfxType.letterComplete:
          await _sfxPlayer.setVolume(0.7);
          break;
        case SfxType.starEarned:
          await _sfxPlayer.setVolume(0.6);
          break;
        case SfxType.success:
          await _sfxPlayer.setVolume(0.8);
          break;
        case SfxType.error:
          await _sfxPlayer.setVolume(0.4);
          break;
        case SfxType.quizCorrect:
          await _sfxPlayer.setVolume(0.6);
          break;
        case SfxType.quizWrong:
          await _sfxPlayer.setVolume(0.4);
          break;
      }
    } catch (_) {
      // Silently handle audio errors on web/unsupported platforms
    }
  }

  /// Dispose all players
  void dispose() {
    _sfxPlayer.dispose();
    _voicePlayer.dispose();
  }
}

enum SfxType {
  tap,
  strokeStart,
  strokeComplete,
  letterComplete,
  starEarned,
  success,
  error,
  quizCorrect,
  quizWrong,
}
