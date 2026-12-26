import 'dart:typed_data';
import 'dart:ui' as ui;

import 'face_reading.dart';
import 'pixel_source.dart';

/// A photo of one side of a cube and what was read from it.
class FacePhoto {
  const FacePhoto._(this.image, this.reading);

  final ui.Image image;
  final FaceReading reading;

  static Future<FacePhoto> read(Uint8List encoded) async {
    final codec = await ui.instantiateImageCodec(encoded);
    final image = (await codec.getNextFrame()).image;
    codec.dispose();
    try {
      final bytes = (await image.toByteData())!;
      final pixels = RgbaPixels(bytes, image.width, image.height);
      return FacePhoto._(image, FaceReading.of(pixels));
    } catch (_) {
      image.dispose();
      rethrow;
    }
  }

  void dispose() => image.dispose();
}
