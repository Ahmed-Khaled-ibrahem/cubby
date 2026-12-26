import 'dart:math';
import 'dart:ui' show Offset;

import 'package:vector_math/vector_math.dart';

/// The angle the cube is seen from: follows a finger, glides on after a flick
/// and can ease back to where it started.
class OrbitController {
  OrbitController({bool fromBelow = false})
    : _homePitch = fromBelow ? -_startPitch : _startPitch;

  static const _homeYaw = -0.62;
  static const _startPitch = 0.5;
  static const _maxPitch = 1.35;
  static const _maxVelocity = 9.0;
  static const _idleSpinVelocity = 0.35;

  /// Whether the cube slowly spins while nothing else moves it.
  bool idleSpin = false;

  double _yaw = _homeYaw;
  final double _homePitch;
  late double _pitch = _homePitch;
  double _yawVelocity = 0;
  double _pitchVelocity = 0;
  bool _returningHome = false;
  bool _held = false;

  /// The cube's rotation, for both drawing and picking. A matrix rather than a
  /// quaternion, because `Quaternion.rotated` turns the opposite way to the
  /// matrices the engine renders with.
  Matrix4 get rotation => Matrix4.rotationX(_pitch)..rotateY(_yaw);

  /// Stops all motion for as long as a finger is down.
  void hold() {
    _held = true;
    _returningHome = false;
    _yawVelocity = _pitchVelocity = 0;
  }

  void rotateBy(Offset radians) {
    _yaw += radians.dx;
    _pitch = (_pitch + radians.dy).clamp(-_maxPitch, _maxPitch);
  }

  /// Lets go, gliding on at the finger's speed.
  void release(Offset radiansPerSecond) {
    _held = false;
    _yawVelocity = radiansPerSecond.dx.clamp(-_maxVelocity, _maxVelocity);
    _pitchVelocity = radiansPerSecond.dy.clamp(-_maxVelocity, _maxVelocity);
  }

  void returnHome() {
    release(Offset.zero);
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
    if (_yawVelocity.abs() + _pitchVelocity.abs() < 0.02) {
      if (!idleSpin || _held) return false;
      _yaw += _idleSpinVelocity * delta;
      return true;
    }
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
