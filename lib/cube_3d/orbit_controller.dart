import 'dart:math';
import 'dart:ui' show Offset;

import 'package:vector_math/vector_math.dart';

/// The angle the cube is seen from: follows a finger, glides on after a flick
/// and can ease back to where it started.
class OrbitController {
  static const _homeYaw = -0.62;
  static const _homePitch = 0.5;
  static const _maxPitch = 1.35;
  static const _maxVelocity = 9.0;

  double _yaw = _homeYaw;
  double _pitch = _homePitch;
  double _yawVelocity = 0;
  double _pitchVelocity = 0;
  bool _returningHome = false;

  /// The cube's rotation, for both drawing and picking. A matrix rather than a
  /// quaternion, because `Quaternion.rotated` turns the opposite way to the
  /// matrices the engine renders with.
  Matrix4 get rotation => Matrix4.rotationX(_pitch)..rotateY(_yaw);

  void stop() {
    _returningHome = false;
    _yawVelocity = _pitchVelocity = 0;
  }

  void rotateBy(Offset radians) {
    _yaw += radians.dx;
    _pitch = (_pitch + radians.dy).clamp(-_maxPitch, _maxPitch);
  }

  void fling(Offset radiansPerSecond) {
    _yawVelocity = radiansPerSecond.dx.clamp(-_maxVelocity, _maxVelocity);
    _pitchVelocity = radiansPerSecond.dy.clamp(-_maxVelocity, _maxVelocity);
  }

  void returnHome() {
    stop();
    // Take the short way round after several full spins.
    _yaw = _homeYaw + (_yaw - _homeYaw + pi) % (2 * pi) - pi;
    _returningHome = true;
  }

  /// Advances the motion. Returns whether the cube moved.
  bool tick(double delta) {
    if (_returningHome) {
      _easeHome(delta);
      return true;
    }
    if (_yawVelocity.abs() + _pitchVelocity.abs() < 0.02) return false;
    rotateBy(Offset(_yawVelocity, _pitchVelocity) * delta);
    final friction = exp(-3.5 * delta);
    _yawVelocity *= friction;
    _pitchVelocity *= friction;
    return true;
  }

  void _easeHome(double delta) {
    final blend = 1 - exp(-10 * delta);
    _yaw += (_homeYaw - _yaw) * blend;
    _pitch += (_homePitch - _pitch) * blend;
    final remaining = (_yaw - _homeYaw).abs() + (_pitch - _homePitch).abs();
    if (remaining < 0.001) _returningHome = false;
  }
}
