import 'dart:math';
import 'dart:ui';

/// A layer that follows the finger, then springs to the nearest quarter turn.
class LayerDrag {
  LayerDrag({
    required this.axis,
    required this.layer,
    required this.origin,
    required this.radiansPerPixel,
  });

  static const _stiffness = 520.0;
  static const _damping = 36.0;

  final int axis;
  final int layer;
  final Offset origin;

  /// How much each pixel of finger travel turns the layer, per direction.
  final Offset radiansPerPixel;

  double angle = 0;
  double _velocity = 0;
  bool released = false;
  int targetQuarters = 0;

  double _toRadians(Offset pixels) =>
      pixels.dx * radiansPerPixel.dx + pixels.dy * radiansPerPixel.dy;

  void moveTo(Offset position) => angle = _toRadians(position - origin);

  void release(Offset pixelsPerSecond) {
    if (released) return;
    released = true;
    _velocity = _toRadians(pixelsPerSecond).clamp(-14.0, 14.0);
    // A quick flick carries on to the next quarter.
    targetQuarters = ((angle + _velocity * 0.12) / (pi / 2)).round();
  }

  /// Advances the spring. Returns true once the layer is at rest.
  bool settle(double delta) {
    const steps = 4;
    final target = targetQuarters * pi / 2;
    for (var i = 0; i < steps; i++) {
      final force = -_stiffness * (angle - target) - _damping * _velocity;
      _velocity += force * delta / steps;
      angle += _velocity * delta / steps;
    }
    return (angle - target).abs() < 0.004 && _velocity.abs() < 0.08;
  }
}
