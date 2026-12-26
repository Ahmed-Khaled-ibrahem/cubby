import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cube/cube.dart';
import '../../cube_flat/flat_cube_view.dart';
import '../../l10n/generated/app_localizations.dart';
import '../settings/preferred_cube_view.dart';
import '../settings/settings_cubit.dart';
import '../settings/settings_state.dart';
import 'turn_count.dart';

/// The cube while solving, in 3D or flat, with a button to switch.
class SolveCubeView extends StatelessWidget {
  const SolveCubeView({
    super.key,
    this.hint,
    this.turnCount,
    this.onStickerTap,
  });

  final LayerTurn? hint;

  /// A number of turns to show behind the cube.
  final int? turnCount;
  final ValueChanged<int>? onStickerTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<SettingsCubit>();
    final settings = context.watch<SettingsCubit>().state;
    final isFlat = settings.viewMode == CubeViewMode.flat;
    return Stack(
      children: [
        PositionedDirectional(top: 0, start: 16, child: TurnCount(turnCount)),
        Positioned.fill(
          child: isFlat
              ? FlatCubeView(
                  look: settings.look,
                  turnSpeed: settings.turnSpeed.factor,
                  feedback: settings.feedback,
                  hint: hint,
                  onStickerTap: onStickerTap,
                )
              : PreferredCubeView(
                  canTurnLayers: false,
                  hint: hint,
                  onStickerTap: onStickerTap,
                ),
        ),
        PositionedDirectional(
          top: 0,
          end: 8,
          child: IconButton.filledTonal(
            tooltip: isFlat ? l10n.view3d : l10n.viewFlat,
            onPressed: () => cubit.setViewMode(
              isFlat ? CubeViewMode.threeD : CubeViewMode.flat,
            ),
            icon: Icon(isFlat ? Icons.view_in_ar : Icons.grid_on),
          ),
        ),
      ],
    );
  }
}
