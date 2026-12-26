import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cube/cube.dart';
import '../../cube/scan/color_matcher.dart';
import '../../cube/scan/face_straightener.dart';
import '../../cube/scan/lab_color.dart';
import 'face_photo.dart';
import 'face_reading.dart';
import 'face_watcher.dart';
import 'pixel_source.dart';
import 'scan_state.dart';
import 'typical_colors.dart';

/// Takes a photo and returns the encoded image.
typedef Shoot = Future<Uint8List> Function();

/// Collects a photo of each side, then works out the whole cube.
class ScanCubit extends Cubit<ScanState> {
  ScanCubit() : super(const ScanState());

  /// Time to see an automatic photo, and to refuse it.
  static const _acceptDelay = Duration(milliseconds: 1100);

  final Map<CubeFace, List<LabColor>> _colors = {};

  final FaceWatcher _watcher = FaceWatcher();
  Timer? _acceptTimer;

  /// Checks a live camera frame, and takes a photo with [shoot] once it shows
  /// the right side, held still.
  void watch(PixelSource frame, Shoot shoot) {
    if (isClosed || state.isBusy || state.photo != null) return;
    final reading = FaceReading.of(frame, detail: 8);
    if (!reading.isFace) _watcher.lose();
    final isSeen =
        reading.isFace &&
        !_watcher.isDone(reading) &&
        otherColor(reading.middle, state.face) == null;
    if (isSeen && _watcher.isSteady(reading)) {
      unawaited(capture(shoot, isAutomatic: true));
    } else if (isSeen != state.isFaceSeen) {
      emit(ScanState(step: state.step, isFaceSeen: isSeen));
    }
  }

  /// Takes a photo with [shoot] and reads the side being scanned from it.
  Future<void> capture(Shoot shoot, {bool isAutomatic = false}) async {
    if (state.isBusy || state.photo != null) return;
    final step = state.step;
    emit(ScanState(step: step, isFaceSeen: isAutomatic, isBusy: true));
    try {
      final photo = await FacePhoto.read(await shoot());
      if (isClosed) return photo.dispose();
      final looksLike = otherColor(photo.reading.middle, state.face);
      // The cube may have moved since the last frame. Then let the user decide.
      final isSure = isAutomatic && photo.reading.isFace && looksLike == null;
      emit(
        ScanState(
          step: step,
          photo: photo,
          looksLike: looksLike,
          isAutomatic: isSure,
        ),
      );
      if (isSure) _acceptTimer = Timer(_acceptDelay, accept);
    } catch (error, stack) {
      if (isClosed) return;
      _watcher.finish();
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
    _acceptTimer?.cancel();
    _colors[state.face] = photo.reading.colors;
    if (state.step < scanOrder.length - 1) return _goTo(state.step + 1);

    emit(ScanState(step: state.step, photo: photo, isBusy: true));
    final cube = await compute(_readCube, [
      for (final face in CubeFace.values) ..._colors[face]!,
    ]);
    if (isClosed) return;
    emit(ScanState(step: state.step, photo: photo, result: cube));
  }

  void _goTo(int step) {
    _acceptTimer?.cancel();
    _watcher.finish();
    final photo = state.photo;
    emit(ScanState(step: step));
    photo?.dispose();
  }

  @override
  Future<void> close() {
    _acceptTimer?.cancel();
    state.photo?.dispose();
    return super.close();
  }
}

Cube _readCube(List<LabColor> samples) => straightenFaces(matchColors(samples));
