// Domain entity for audio layer.
class AudioLayer {
  final String path;
  Duration start;
  Duration end;
  double volume; // 0.0 - 1.0
  bool isMuted;
  bool isEnabled;

  AudioLayer({
    required this.path,
    this.start = Duration.zero,
    required this.end,
    this.volume = 1.0,
    this.isMuted = false,
    this.isEnabled = true,
  });

  AudioLayer copyWith({
    Duration? start, Duration? end, double? volume, bool? isMuted, bool? isEnabled,
  }) {
    return AudioLayer(
      path: path,
      start: start ?? this.start,
      end: end ?? this.end,
      volume: volume ?? this.volume,
      isMuted: isMuted ?? this.isMuted,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}