// Domain entity for video clip.
class Clip {
  final String path;
  final Duration start;
  final Duration end;
  bool isEnabled;

  Clip({
    required this.path,
    this.start = Duration.zero,
    required this.end,
    this.isEnabled = true,
  });

  Clip copyWith({Duration? start, Duration? end, bool? isEnabled}) {
    return Clip(
      path: path,
      start: start ?? this.start,
      end: end ?? this.end,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}