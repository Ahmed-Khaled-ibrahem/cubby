import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cube/cube.dart';
import '../../cube/scan/color_matcher.dart';
import '../../cube/scan/face_straightener.dart';
import '../../cube/scan/lab_color.dart';
import 'face_photo.dart';
import 'scan_state.dart';

/// Collects a photo of each side, then works out the whole cube.
class ScanCubit extends Cubit<ScanState> {
  ScanCubit() : super(const ScanState());

  final Map<CubeFace, List<LabColor>> _colors = {};

  /// Takes a photo with [shoot] and reads the side being scanned from it.
  Future<void> capture(Future<Uint8List> Function() shoot) async {
    if (state.isBusy || state.photo != null) return;
    final step = state.step;
    emit(ScanState(step: step, isBusy: true));
    try {
      final photo = await FacePhoto.read(await shoot());
      if (isClosed) return photo.dispose();
      emit(
        ScanState(
          step: step,
          photo: photo,
          looksLike: _otherColor(photo.colors[4], state.face),
        ),
      );
    } catch (error, stack) {
      if (isClosed) return;
      emit(ScanState(step: step, photoFailed: true));
      addError(error, stack);
    }
  }

  /// Drops the photo, to take it again.
  void retake() => _goTo(state.step);

  void previousSide() {
    if (state.step > 0 && !state.isBusy) _goTo(state.step - 1);
  }

  /// Accepts the photo and moves on to the next side.
  Future<void> accept() async {
    final photo = state.photo;
    if (photo == null || state.isBusy) return;
    _colors[state.face] = photo.colors;
    if (state.step < scanOrder.length - 1) return _goTo(state.step + 1);

    emit(ScanState(step: state.step, photo: photo, isBusy: true));
    final cube = await compute(_readCube, [
      for (final face in CubeFace.values) ..._colors[face]!,
    ]);
    if (isClosed) return;
    emit(ScanState(step: state.step, photo: photo, result: cube));
  }

  void _goTo(int step) {
    final photo = state.photo;
    emit(ScanState(step: step));
    photo?.dispose();
  }

  @override
  Future<void> close() {
    state.photo?.dispose();
    return super.close();
  }
}

Cube _readCube(List<LabColor> samples) => straightenFaces(matchColors(samples));

/// Typical sticker colors in a photo. Only used to notice a wrong side: the
/// cube itself is read by comparing its stickers with each other.
final _typicalColors = {
  CubeFace.u: LabColor.fromRgb(225, 228, 225),
  CubeFace.r: LabColor.fromRgb(185, 30, 45),
  CubeFace.f: LabColor.fromRgb(20, 145, 75),
  CubeFace.d: LabColor.fromRgb(225, 205, 40),
  CubeFace.l: LabColor.fromRgb(235, 95, 30),
  CubeFace.b: LabColor.fromRgb(20, 70, 165),
};

/// The color that [sample] is clearly closer to than to [expected], if any.
CubeFace? _otherColor(LabColor sample, CubeFace expected) {
  double distance(CubeFace color) => sample.distanceTo(_typicalColors[color]!);
  final nearest = CubeFace.values.reduce(
    (a, b) => distance(a) <= distance(b) ? a : b,
  );
  // Warm light and logos shift colors, so leave some room for doubt.
  return distance(nearest) * 1.6 < distance(expected) ? nearest : null;
}
