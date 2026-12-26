import 'dart:typed_data';

typedef Rgb = (int red, int green, int blue);

/// An image whose pixels can be read, whatever its format.
abstract interface class PixelSource {
  int get width;
  int get height;

  Rgb at(int x, int y);
}

/// Decoded pixels, four bytes each.
class RgbaPixels implements PixelSource {
  const RgbaPixels(this._bytes, this.width, this.height);

  final ByteData _bytes;
  @override
  final int width;
  @override
  final int height;

  @override
  Rgb at(int x, int y) {
    final offset = (y * width + x) * 4;
    return (
      _bytes.getUint8(offset),
      _bytes.getUint8(offset + 1),
      _bytes.getUint8(offset + 2),
    );
  }
}
