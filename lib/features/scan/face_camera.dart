import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import 'camera_pixels.dart';
import 'pixel_source.dart';
import 'scan_cubit.dart';

/// A square camera preview.
///
/// Calls [onReady] with a function that takes a photo, or with null while the
/// camera can't be used, and [onFrame] with live frames.
class FaceCamera extends StatefulWidget {
  const FaceCamera({super.key, required this.onReady, required this.onFrame});

  final ValueChanged<Shoot?> onReady;
  final void Function(PixelSource frame, Shoot shoot) onFrame;

  @override
  State<FaceCamera> createState() => _FaceCameraState();
}

class _FaceCameraState extends State<FaceCamera> {
  late final AppLifecycleListener _lifecycle;

  /// Checking every frame would only drain the battery.
  static const _timeBetweenFrames = Duration(milliseconds: 100);

  CameraController? _camera;
  final Stopwatch _sinceFrame = Stopwatch()..start();
  Object? _error;
  bool _isOpening = false;

  // Other apps can't use the camera while this one holds it, so let go of it in
  // the background. The permission dialog doesn't count as background.
  bool _wasHidden = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () {
        _wasHidden = true;
        _close();
      },
      onResume: () {
        if (_wasHidden) _open();
        _wasHidden = false;
      },
    );
    _open();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    final camera = _camera;
    if (camera != null) _release(camera);
    super.dispose();
  }

  Future<void> _open() async {
    if (_isOpening || _camera != null) return;
    _isOpening = true;
    if (_error != null) setState(() => _error = null);
    CameraController? camera;
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) throw CameraException('NoCamera', null);
      camera = CameraController(
        cameras.firstWhere(
          (c) => c.lensDirection == CameraLensDirection.back,
          orElse: () => cameras.first,
        ),
        ResolutionPreset.high,
        enableAudio: false,
      );
      await camera.initialize();
      await camera.lockCaptureOrientation(DeviceOrientation.portraitUp);
      await _turnFlashOff(camera);
      if (!mounted || _wasHidden) return await camera.dispose();
      setState(() => _camera = camera);
      widget.onReady(_shoot);
      await _watch(camera);
    } catch (error) {
      unawaited(camera?.dispose());
      if (mounted) setState(() => _error = error);
    } finally {
      _isOpening = false;
    }
  }

  /// The flash would only add glare. Some devices don't have one.
  Future<void> _turnFlashOff(CameraController camera) async {
    try {
      await camera.setFlashMode(FlashMode.off);
    } on CameraException {
      return;
    }
  }

  /// Passes on live frames. Without them, the shutter button still works.
  Future<void> _watch(CameraController camera) async {
    try {
      await camera.startImageStream((frame) {
        if (!mounted || camera != _camera) return;
        if (_sinceFrame.elapsed < _timeBetweenFrames) return;
        _sinceFrame.reset();
        final pixels = cameraPixels(frame);
        if (pixels != null) widget.onFrame(pixels, _shoot);
      });
    } on CameraException {
      return;
    }
  }

  void _close() {
    final camera = _camera;
    if (camera == null) return;
    setState(() => _camera = null);
    widget.onReady(null);
    _release(camera);
  }

  Future<void> _release(CameraController camera) async {
    try {
      if (camera.value.isStreamingImages) await camera.stopImageStream();
    } finally {
      await camera.dispose();
    }
  }

  Future<Uint8List> _shoot() async {
    final file = File((await _camera!.takePicture()).path);
    try {
      return await file.readAsBytes();
    } finally {
      await file.delete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final error = _error;
    if (error != null) return _CameraError(error, onRetry: _open);
    final camera = _camera;
    if (camera == null) {
      return const Center(child: CircularProgressIndicator());
    }
    // The preview's size is given for a phone held sideways.
    final size = camera.value.previewSize!.flipped;
    return ClipRect(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox.fromSize(size: size, child: CameraPreview(camera)),
      ),
    );
  }
}

class _CameraError extends StatelessWidget {
  const _CameraError(this.error, {required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final error = this.error;
    final isDenied =
        error is CameraException &&
        (error.code.contains('Access') || error.code.contains('Permission'));
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 16,
        children: [
          Text(
            isDenied ? l10n.cameraDenied : l10n.cameraFailed,
            textAlign: TextAlign.center,
          ),
          FilledButton.tonal(onPressed: onRetry, child: Text(l10n.tryAgain)),
        ],
      ),
    );
  }
}
