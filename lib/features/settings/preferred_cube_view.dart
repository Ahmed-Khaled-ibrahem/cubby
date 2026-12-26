import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../cube/cube.dart';
import '../../cube_3d/cube_view.dart';
import 'settings_cubit.dart';

/// A [CubeView] that looks and moves the way the user chose in the settings.
class PreferredCubeView extends StatelessWidget {
  const PreferredCubeView({
    super.key,
    this.idleSpin = false,
    this.canTurnLayers = true,
    this.seenFromBelow = false,
    this.hint,
    this.onStickerTap,
  });

  final bool idleSpin;
  final bool canTurnLayers;
  final bool seenFromBelow;
  final LayerTurn? hint;
  final ValueChanged<int>? onStickerTap;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsCubit>().state;
    return CubeView(
      look: settings.look,
      turnSpeed: settings.turnSpeed.factor,
      feedback: settings.feedback,
      idleSpin: idleSpin,
      canTurnLayers: canTurnLayers,
      seenFromBelow: seenFromBelow,
      hint: hint,
      onStickerTap: onStickerTap,
    );
  }
}
