import 'dart:typed_data';
import 'dart:ui' as ui;

import '../../cube/scan/lab_color.dart';

/// A photo of one side of a cube and the colors of its nine stickers.
class FacePhoto {
  const FacePhoto._(this.image, this.colors);

  /// Free space around the 3x3 grid, as a fraction of the square that is cut
  /// from the middle of the photo. The camera preview shows the same square.
  static const gridInset = 0.12;

  /// How much of a grid cell is sampled, to stay clear of the sticker's edges.
  static const _sampledPart = 0.4;

  final ui.Image image;

  /// In reading order.
  final List<LabColor> colors;

  static Future<FacePhoto> read(Uint8List encoded) async {
    final codec = await ui.instantiateImageCodec(encoded);
    final image = (await codec.getNextFrame()).image;
    codec.dispose();
    try {
      final pixels = await image.toByteData();
      return FacePhoto._(image, _sample(pixels!, image.width, image.height));
    } catch (_) {
      image.dispose();
      rethrow;
    }
  }

  void dispose() => image.dispose();

  static List<LabColor> _sample(ByteData pixels, int width, int height) {
    final square = width < height ? width : height;
    final cell = square * (1 - 2 * gridInset) / 3;
    final left = (width - square) / 2 + square * gridInset;
    final top = (height - square) / 2 + square * gridInset;
    return [
      for (var row = 0; row < 3; row++)
        for (var col = 0; col < 3; col++)
          _medianColor(
            pixels,
            width,
            centerX: left + (col + 0.5) * cell,
            centerY: top + (row + 0.5) * cell,
            reach: cell * _sampledPart / 2,
          ),
    ];
  }

  /// The median ignores small highlights, scratches and logos.
  static LabColor _medianColor(
    ByteData pixels,
    int width, {
    required double centerX,
    required double centerY,
    required double reach,
  }) {
    const steps = 20;
    final channels = [<int>[], <int>[], <int>[]];
    for (var i = 0; i <= steps; i++) {
      final y = (centerY + reach * (2 * i / steps - 1)).floor();
      for (var j = 0; j <= steps; j++) {
        final x = (centerX + reach * (2 * j / steps - 1)).floor();
        final offset = (y * width + x) * 4;
        for (var c = 0; c < 3; c++) {
          channels[c].add(pixels.getUint8(offset + c));
        }
      }
    }
    int median(List<int> values) => (values..sort())[values.length ~/ 2];
    return LabColor.fromRgb(
      median(channels[0]),
      median(channels[1]),
      median(channels[2]),
    );
  }
}
