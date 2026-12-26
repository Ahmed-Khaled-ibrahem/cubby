import 'package:material_ui/material_ui.dart';

import '../cube/cube.dart';
import '../cube_3d/cube_look.dart';

/// One face of the cube, drawn flat.
class FaceGrid extends StatelessWidget {
  const FaceGrid({
    super.key,
    required this.cube,
    required this.face,
    required this.look,
    this.onStickerTap,
  });

  final Cube cube;
  final CubeFace face;
  final CubeLook look;

  /// Called with the index in [Facelet.all] of a tapped sticker.
  final ValueChanged<int>? onStickerTap;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxWidth / 3;
          return DecoratedBox(
            decoration: BoxDecoration(
              color: look.bodyColor,
              borderRadius: BorderRadius.circular(cell * 0.2),
            ),
            child: Column(
              children: [
                for (var row = 0; row < 3; row++)
                  Expanded(
                    child: Row(
                      // A face is never mirrored, whatever the language.
                      textDirection: TextDirection.ltr,
                      children: [
                        for (var col = 0; col < 3; col++)
                          Expanded(child: _sticker(row * 3 + col, cell)),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _sticker(int offset, double cell) {
    final index = Facelet.firstOf(face) + offset;
    final onTap = onStickerTap;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap == null ? null : () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.all(cell * (1 - look.tileSize) / 2),
        decoration: BoxDecoration(
          color: look.colors[cube.stickers[index]] ?? CubeLook.unknownColor,
          borderRadius: BorderRadius.circular(cell * look.tileCornerRadius),
        ),
      ),
    );
  }
}
