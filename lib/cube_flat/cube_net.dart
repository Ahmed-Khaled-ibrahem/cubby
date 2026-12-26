import 'package:material_ui/material_ui.dart';

import '../cube/cube.dart';
import '../cube_3d/cube_look.dart';
import 'face_grid.dart';

/// All six faces unfolded, as a dimmed map with the current face standing out.
class CubeNet extends StatelessWidget {
  const CubeNet({
    super.key,
    required this.cube,
    required this.look,
    required this.current,
    required this.onFaceTap,
  });

  /// Column and row of each face on the map.
  static const _places = {
    CubeFace.u: (1, 0),
    CubeFace.l: (0, 1),
    CubeFace.f: (1, 1),
    CubeFace.r: (2, 1),
    CubeFace.b: (3, 1),
    CubeFace.d: (1, 2),
  };

  final Cube cube;
  final CubeLook look;
  final CubeFace current;
  final ValueChanged<CubeFace> onFaceTap;

  @override
  Widget build(BuildContext context) {
    final highlight = Theme.of(context).colorScheme.primary;
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.maxWidth / 4;
          return Stack(
            children: [
              for (final MapEntry(key: face, value: (column, row))
                  in _places.entries)
                Positioned(
                  left: column * size,
                  top: row * size,
                  width: size,
                  height: size,
                  child: GestureDetector(
                    onTap: () => onFaceTap(face),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: face == current ? 1 : 0.4,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(size * 0.12),
                          color: face == current ? highlight : null,
                        ),
                        child: FaceGrid(cube: cube, face: face, look: look),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
