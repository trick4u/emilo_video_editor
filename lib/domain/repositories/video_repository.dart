// Abstract repository for video operations.
import '../entities/clip.dart';
import '../entities/audio_layer.dart';
import '../entities/overlay.dart';

abstract class VideoRepository {
  Future<String> exportVideo({
    required List<Clip> clips,
    required List<AudioLayer> audios,
    required List<Overlay> overlays,
    required String outputPath,
    int? width, int? height, int? bitrate,
  });
}