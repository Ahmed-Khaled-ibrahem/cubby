import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import 'face_camera.dart';
import 'scan_cubit.dart';

/// The shutter button, or the choice to keep the photo or take it again.
class ScanControls extends StatelessWidget {
  const ScanControls({super.key, required this.shoot});

  /// Takes a photo. Null while the camera isn't ready.
  final Shoot? shoot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<ScanCubit>();
    final state = context.watch<ScanCubit>().state;
    final shoot = this.shoot;
    final isBusy = state.isBusy;
    return SizedBox(
      height: 72,
      child: state.photo != null
          ? Row(
              spacing: 12,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: isBusy ? null : cubit.retake,
                    child: Text(l10n.scanRetake),
                  ),
                ),
                Expanded(
                  child: FilledButton(
                    onPressed: isBusy ? null : cubit.accept,
                    child: Text(l10n.scanAccept),
                  ),
                ),
              ],
            )
          : Row(
              children: [
                Expanded(
                  child: state.step == 0
                      ? const SizedBox.shrink()
                      : TextButton(
                          onPressed: isBusy ? null : cubit.previousSide,
                          child: Text(l10n.previousSide),
                        ),
                ),
                IconButton.filled(
                  tooltip: l10n.scanShoot,
                  iconSize: 36,
                  padding: const EdgeInsets.all(16),
                  onPressed: shoot == null || isBusy
                      ? null
                      : () => cubit.capture(shoot),
                  icon: const Icon(Icons.camera_alt),
                ),
                const Spacer(),
              ],
            ),
    );
  }
}
