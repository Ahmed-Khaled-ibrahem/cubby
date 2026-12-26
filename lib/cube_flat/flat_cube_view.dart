import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../core/feedback_style.dart';
import '../cube/cube.dart';
import '../cube/cube_cubit.dart';
import '../cube_3d/cube_look.dart';
import '../l10n/cube_texts.dart';
import '../l10n/generated/app_localizations.dart';
import 'cube_net.dart';
import 'face_grid.dart';
import 'turn_ticker.dart';

/// The cube of the nearest [CubeCubit], one face at a time, over a map of all
/// six.
class FlatCubeView extends StatefulWidget {
  const FlatCubeView({
    super.key,
    required this.look,
    this.turnSpeed = 1,
    this.feedback = const FeedbackStyle(),
    this.hint,
    this.onStickerTap,
  });

  final CubeLook look;
  final double turnSpeed;
  final FeedbackStyle feedback;

  /// A turn to point out. The view moves to the face that turns.
  final LayerTurn? hint;

  /// Called with the index in [Facelet.all] of a tapped sticker.
  final ValueChanged<int>? onStickerTap;

  @override
  State<FlatCubeView> createState() => _FlatCubeViewState();
}

class _FlatCubeViewState extends State<FlatCubeView> {
  /// The way the arrows go: once around the sides, then top and bottom.
  static const _order = [
    CubeFace.f,
    CubeFace.r,
    CubeFace.b,
    CubeFace.l,
    CubeFace.u,
    CubeFace.d,
  ];

  late final TurnTicker _ticker = TurnTicker(context.read<CubeCubit>());
  late CubeFace _face = widget.hint?.face ?? CubeFace.f;

  @override
  void initState() {
    super.initState();
    _configureTicker();
  }

  @override
  void didUpdateWidget(FlatCubeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _configureTicker();
    if (widget.hint != oldWidget.hint) _face = widget.hint?.face ?? _face;
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _configureTicker() => _ticker
    ..speed = widget.turnSpeed
    ..feedback = widget.feedback;

  void _show(CubeFace face) => setState(() => _face = face);

  void _step(int by) =>
      _show(_order[(_order.indexOf(_face) + by) % _order.length]);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cube = context.watch<CubeCubit>().state.cube;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        spacing: 8,
        children: [
          Expanded(
            flex: 2,
            child: Center(
              child: CubeNet(
                cube: cube,
                look: widget.look,
                current: _face,
                onFaceTap: _show,
              ),
            ),
          ),
          Text(
            l10n.sideName(_face),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          Expanded(
            flex: 3,
            child: Row(
              // The arrows follow the cube, not the reading direction.
              textDirection: TextDirection.ltr,
              children: [
                IconButton.filledTonal(
                  tooltip: l10n.previousSide,
                  onPressed: () => _step(-1),
                  icon: const Icon(Icons.arrow_back, textDirection: .ltr),
                ),
                Expanded(child: Center(child: _currentFace(cube))),
                IconButton.filledTonal(
                  tooltip: l10n.nextSide,
                  onPressed: () => _step(1),
                  icon: const Icon(Icons.arrow_forward, textDirection: .ltr),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _currentFace(Cube cube) {
    final hint = widget.hint;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Stack(
        alignment: Alignment.center,
        children: [
          FaceGrid(
            cube: cube,
            face: _face,
            look: widget.look,
            onStickerTap: widget.onStickerTap,
          ),
          if (hint != null && hint.face == _face)
            IgnorePointer(child: _TurnBadge(hint.clockwiseQuarters)),
        ],
      ),
    );
  }
}

/// A round arrow showing which way to turn the face under it.
class _TurnBadge extends StatelessWidget {
  const _TurnBadge(this.clockwiseQuarters);

  final int clockwiseQuarters;

  @override
  Widget build(BuildContext context) {
    final isCounterclockwise = clockwiseQuarters == 3;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: Colors.black87,
        shape: BoxShape.circle,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.flip(
            flipX: isCounterclockwise,
            child: const Icon(
              Icons.refresh,
              textDirection: TextDirection.ltr,
              color: Colors.white,
              size: 44,
            ),
          ),
          if (clockwiseQuarters == 2)
            const Text('180°', style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
