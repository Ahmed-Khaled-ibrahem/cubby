import 'package:camera/camera.dart';

import 'pixel_source.dart';

/// Wraps a live camera frame, or returns null if its format isn't known.
///
/// Android delivers frames the way the sensor is mounted, which is usually
/// sideways. [sensorTurns] quarters clockwise make them upright.
PixelSource? cameraPixels(CameraImage frame, {required int sensorTurns}) {
  final pixels = switch (frame.format.group) {
    ImageFormatGroup.bgra8888 => _BgraPixels(frame),
    ImageFormatGroup.yuv420 when frame.planes.length == 3 => _YuvPixels(frame),
    _ => null,
  };
  if (pixels == null || pixels.width <= pixels.height) return pixels;
  return TurnedPixels(pixels, sensorTurns);
}

/// What iPhones deliver.
class _BgraPixels implements PixelSource {
  _BgraPixels(CameraImage frame)
    : width = frame.width,
      height = frame.height,
      _plane = frame.planes.single;

  @override
  final int width;
  @override
  final int height;
  final Plane _plane;

  @override
  Rgb at(int x, int y) {
    final bytes = _plane.bytes;
    final offset = y * _plane.bytesPerRow + x * 4;
    return (bytes[offset + 2], bytes[offset + 1], bytes[offset]);
  }
}

/// What Android delivers: brightness, and two color planes at half the size.
class _YuvPixels implements PixelSource {
  _YuvPixels(CameraImage frame)
    : width = frame.width,
      height = frame.height,
      _y = frame.planes[0],
      _u = frame.planes[1],
      _v = frame.planes[2];

  @override
  final int width;
  @override
  final int height;
  final Plane _y;
  final Plane _u;
  final Plane _v;

  @override
  Rgb at(int x, int y) {
    final luma = _read(_y, x, y);
    final u = _read(_u, x ~/ 2, y ~/ 2) - 128;
    final v = _read(_v, x ~/ 2, y ~/ 2) - 128;
    int channel(double value) => value.round().clamp(0, 255);
    return (
      channel(luma + 1.402 * v),
      channel(luma - 0.344 * u - 0.714 * v),
      channel(luma + 1.772 * u),
    );
  }

  static int _read(Plane plane, int x, int y) =>
      plane.bytes[y * plane.bytesPerRow + x * (plane.bytesPerPixel ?? 1)];
}
