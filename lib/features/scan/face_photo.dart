import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'face_reading.dart';
import 'pixel_source.dart';

/// A still picture of one side of a cube and what was read from it.
class FacePhoto {
  const FacePhoto._(this.image, this.reading);

  /// Enough to look sharp on the screen, and quick to copy.
  static const _size = 400;

  /// The square in the middle of the frame.
  final ui.Image image;
  final FaceReading reading;

  /// Keeps a live camera [frame], which is much faster than taking a photo.
  static Future<FacePhoto> of(PixelSource frame) async {
    final reading = FaceReading.of(frame);
    final square = min(frame.width, frame.height);
    final left = (frame.width - square) ~/ 2;
    final top = (frame.height - square) ~/ 2;
    final bytes = Uint8List(_size * _size * 4);
    var offset = 0;
    for (var y = 0; y < _size; y++) {
      for (var x = 0; x < _size; x++) {
        final (red, green, blue) = frame.at(
          left + x * square ~/ _size,
          top + y * square ~/ _size,
        );
        bytes[offset++] = red;
        bytes[offset++] = green;
        bytes[offset++] = blue;
        bytes[offset++] = 255;
      }
    }
    final image = Completer<ui.Image>();
    ui.decodeImageFromPixels(
      bytes,
      _size,
      _size,
      ui.PixelFormat.rgba8888,
      image.complete,
    );
    return FacePhoto._(await image.future, reading);
  }

  void dispose() => image.dispose();
}
