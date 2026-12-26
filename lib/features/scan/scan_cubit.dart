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
import 'side_check.dart';

/// Collects a picture of each side, then works out the whole cube.
class ScanCubit extends Cubit<ScanState> {
  ScanCubit() : super(const ScanState());

  /// Time to see an automatic picture, and to refuse it.
  static const _acceptDelay = Duration(milliseconds: 600);

  final Map<CubeFace, List<LabColor>> _colors = {};
  final FaceWatcher _watcher = FaceWatcher();
  PixelSource? _frame;
  Timer? _acceptTimer;

  /// Checks a live camera frame, and keeps it if it shows the right side, held
  /// still.
  void watch(PixelSource frame) {
    if (isClosed || state.isBusy || state.photo != null) return;
    _frame = frame;
    final reading = FaceReading.of(frame, detail: 8);
    if (!reading.isFace) _watcher.lose();
    final isNewFace = reading.isFace && !_watcher.isDone(reading);
    final isSteady = isNewFace && _watcher.isSteady(reading);
    final other = isNewFace ? _otherSide(reading) : null;
    final isSeen = isNewFace && other == null;
    if (isSeen && isSteady) {
      unawaited(_keep(frame, isAutomatic: true));
      return;
    }
    // Say what is wrong, but not while the cube is being turned.
    final looksLike = isSteady ? other : null;
    if (isSeen == state.isFaceSeen && looksLike == state.looksLike) return;
    emit(ScanState(step: state.step, isFaceSeen: isSeen, looksLike: looksLike));
  }

  /// Keeps the current picture, whatever it shows.
  Future<void> capture() async {
    final frame = _frame;
    if (frame == null || state.isBusy || state.photo != null) return;
    await _keep(frame, isAutomatic: false);
  }

  Future<void> _keep(PixelSource frame, {required bool isAutomatic}) async {
    final step = state.step;
    emit(ScanState(step: step, isFaceSeen: isAutomatic, isBusy: true));
    final photo = await FacePhoto.of(frame);
    if (isClosed) return photo.dispose();
    emit(
      ScanState(
        step: step,
        photo: photo,
        looksLike: isAutomatic ? null : _otherSide(photo.reading),
        isAutomatic: isAutomatic,
      ),
    );
    if (isAutomatic) _acceptTimer = Timer(_acceptDelay, accept);
  }

  CubeFace? _otherSide(FaceReading reading) => otherSide(
    reading.middle,
    expected: state.face,
    scanned: {for (final face in _colors.keys) face: _colors[face]![4]},
  );

  /// Drops the picture, to take it again.
  void retake() => _goTo(state.step);

  void previousSide() {
    if (state.step > 0 && !state.isBusy) _goTo(state.step - 1);
  }

  /// Accepts the picture and moves on to the next side.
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
