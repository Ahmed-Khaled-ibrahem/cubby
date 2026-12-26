import '../../cube/cube.dart';
import 'face_photo.dart';

/// The sides in the order they are scanned: around the cube, then the top and
/// bottom.
const scanOrder = [
  CubeFace.f,
  CubeFace.r,
  CubeFace.b,
  CubeFace.l,
  CubeFace.u,
  CubeFace.d,
];

class ScanState {
  const ScanState({
    this.step = 0,
    this.photo,
    this.looksLike,
    this.isFaceSeen = false,
    this.isAutomatic = false,
    this.isBusy = false,
    this.photoFailed = false,
    this.result,
  });

  /// The position in [scanOrder] of the side being scanned.
  final int step;

  /// The photo waiting for the user's approval.
  final FacePhoto? photo;

  /// The color the middle of [photo] seems to have, if it isn't the expected
  /// one.
  final CubeFace? looksLike;

  /// Whether the live picture shows the side being scanned.
  final bool isFaceSeen;

  /// Whether [photo] was taken by the app and will be accepted by itself.
  final bool isAutomatic;
  final bool isBusy;
  final bool photoFailed;

  /// The whole cube, once every side has been scanned.
  final Cube? result;

  CubeFace get face => scanOrder[step];

  /// The side that has to point up while [face] is scanned.
  CubeFace get faceOnTop => switch (face) {
    CubeFace.u => CubeFace.b,
    CubeFace.d => CubeFace.f,
    _ => CubeFace.u,
  };
}
