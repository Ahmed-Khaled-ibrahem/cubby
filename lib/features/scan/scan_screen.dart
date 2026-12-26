import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/cube_backdrop.dart';
import '../../cube/cube.dart';
import '../../l10n/cube_texts.dart';
import '../../l10n/generated/app_localizations.dart';
import '../settings/settings_cubit.dart';
import 'face_camera.dart';
import 'face_guide.dart';
import 'scan_controls.dart';
import 'scan_cubit.dart';
import 'scan_state.dart';

/// Reads a real cube with the camera, one side at a time, and pops with the
/// [Cube] it found.
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  Shoot? _shoot;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ScanCubit(),
      child: BlocListener<ScanCubit, ScanState>(
        listener: (context, state) {
          if (state.result != null) Navigator.of(context).pop(state.result);
          final haptics = context.read<SettingsCubit>().state.haptics;
          if (state.isAutomatic && haptics) HapticFeedback.mediumImpact();
        },
        child: CubeBackdrop(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(title: Text(AppLocalizations.of(context).scanTitle)),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  spacing: 16,
                  children: [
                    const _Instructions(),
                    Expanded(
                      child: Center(
                        child: _Viewfinder(
                          onCameraReady: (shoot) =>
                              setState(() => _shoot = shoot),
                        ),
                      ),
                    ),
                    ScanControls(shoot: _shoot),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Instructions extends StatelessWidget {
  const _Instructions();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = context.watch<ScanCubit>().state;
    final looksLike = state.looksLike;
    final warning = state.photoFailed
        ? l10n.photoFailed
        : looksLike != null
        ? l10n.scanWrongSide(_inSentence(l10n, looksLike))
        : null;
    final tip = state.photo == null
        ? l10n.scanTip
        : state.isAutomatic
        ? l10n.scanGotIt
        : l10n.scanCheckPhoto;
    return Column(
      spacing: 4,
      children: [
        Text(
          l10n.scanStep(state.step + 1, scanOrder.length),
          style: theme.textTheme.labelLarge,
        ),
        Text(
          l10n.scanSide(
            _inSentence(l10n, state.face),
            _inSentence(l10n, state.faceOnTop),
          ),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
        Text(
          warning ?? tip,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: warning == null ? null : theme.colorScheme.error,
          ),
        ),
      ],
    );
  }

  String _inSentence(AppLocalizations l10n, CubeFace color) =>
      l10n.colorName(color).toLowerCase();
}

/// The camera, or the photo just taken, under the guide.
class _Viewfinder extends StatelessWidget {
  const _Viewfinder({required this.onCameraReady});

  final ValueChanged<Shoot?> onCameraReady;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ScanCubit>().state;
    final colors = context.watch<SettingsCubit>().state.look.colors;
    final photo = state.photo;
    return AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            FaceCamera(
              onReady: onCameraReady,
              onFrame: context.read<ScanCubit>().watch,
            ),
            if (photo != null) RawImage(image: photo.image, fit: BoxFit.cover),
            FaceGuide(
              middle: colors[state.face]!,
              top: colors[state.faceOnTop]!,
              isFaceSeen: state.isFaceSeen || state.isAutomatic,
            ),
          ],
        ),
      ),
    );
  }
}
