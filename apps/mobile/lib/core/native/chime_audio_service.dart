import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

@immutable
class QavahChime {
  const QavahChime({
    required this.key,
    required this.label,
    required this.description,
    this.assetPath,
  });

  final String key;
  final String label;
  final String description;
  final String? assetPath;

  bool get isSilent => assetPath == null;
}

/// Catalog of verified original CC0 reminder chimes bundled in both
/// `assets/audio/` (in-app preview) and `android/app/src/main/res/raw/`
/// (native Android notification channels).
abstract final class QavahChimeCatalog {
  static const List<QavahChime> chimes = [
    QavahChime(
      key: 'gentle_chime',
      label: 'Gentle Chime',
      description: 'Warm soft harmonic bell triad',
      assetPath: 'assets/audio/gentle_chime.wav',
    ),
    QavahChime(
      key: 'morning_bell',
      label: 'Morning Bell',
      description: 'Clear rising dawn chimes',
      assetPath: 'assets/audio/morning_bell.wav',
    ),
    QavahChime(
      key: 'soft_harp',
      label: 'Soft Harp',
      description: 'Quiet arpeggiated harp strum',
      assetPath: 'assets/audio/soft_harp.wav',
    ),
    QavahChime(
      key: 'quiet_bowl',
      label: 'Quiet Bowl',
      description: 'Still singing-bowl resonance',
      assetPath: 'assets/audio/quiet_bowl.wav',
    ),
    QavahChime(
      key: 'silent',
      label: 'Silent',
      description: 'Visual notification only (no sound)',
    ),
  ];

  static QavahChime byKey(String? key) {
    for (final c in chimes) {
      if (c.key == key) return c;
    }
    return chimes.first;
  }
}

/// Plays bundled CC0 reminder chimes in-app using `just_audio`.
class ChimeAudioService {
  AudioPlayer? _player;

  Future<void> preview(String soundKey) async {
    final chime = QavahChimeCatalog.byKey(soundKey);
    if (chime.isSilent) return;
    try {
      final player = _player ??= AudioPlayer();
      await player.stop();
      await player.setAsset(chime.assetPath!);
      await player.play();
    } catch (_) {
      // Gracefully ignore playback failure on headless test runners.
    }
  }

  Future<void> stop() async {
    try {
      await _player?.stop();
    } catch (_) {}
  }

  Future<void> dispose() async {
    try {
      await _player?.dispose();
    } catch (_) {}
    _player = null;
  }
}
