import 'face_reading.dart';

/// Decides when the live camera picture is good enough to take a photo.
class FaceWatcher {
  /// How many frames in a row have to show the same side.
  static const _steadyFrames = 5;

  static const _steadyDifference = 25;
  static const _sameSideDifference = 60;

  FaceReading? _last;
  FaceReading? _done;
  int _steady = 0;

  /// Looks at the next frame. Returns whether the side is being held still.
  bool isSteady(FaceReading reading) {
    final last = _last;
    final isStill =
        last != null && reading.differenceTo(last) < _steadyDifference;
    _steady = isStill ? _steady + 1 : 1;
    _last = reading;
    return _steady >= _steadyFrames;
  }

  /// Forgets the side seen so far, because the picture shows something else.
  void lose() {
    _last = null;
    _done = null;
    _steady = 0;
  }

  /// Marks the side last seen as done, so it isn't photographed again until
  /// the picture changes.
  void finish() {
    _done = _last;
    _last = null;
    _steady = 0;
  }

  /// Whether [reading] still shows the side that was just photographed.
  bool isDone(FaceReading reading) {
    final done = _done;
    if (done == null) return false;
    if (reading.differenceTo(done) < _sameSideDifference) return true;
    _done = null;
    return false;
  }
}
