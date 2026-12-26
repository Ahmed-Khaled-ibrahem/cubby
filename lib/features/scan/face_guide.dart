import 'package:material_ui/material_ui.dart';

import 'face_reading.dart';

/// The grid to line a side up with, drawn over the camera.
///
/// The ring in the middle and the bar on top have the colors those places
/// should have on the real cube.
class FaceGuide extends StatelessWidget {
  const FaceGuide({
    super.key,
    required this.middle,
    required this.top,
    required this.isFaceSeen,
  });

  final Color middle;
  final Color top;

  /// Lights up the grid, to show that the cube is in the right place.
  final bool isFaceSeen;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(painter: _GuidePainter(middle, top, isFaceSeen)),
  );
}

class _GuidePainter extends CustomPainter {
  const _GuidePainter(this.middle, this.top, this.isFaceSeen);

  final Color middle;
  final Color top;
  final bool isFaceSeen;

  @override
  void paint(Canvas canvas, Size size) {
    final inset = size.width * FaceReading.gridInset;
    final cell = (size.width - 2 * inset) / 3;
    final unit = size.width / 100;

    void outline(RRect shape, Color color, double width) {
      final paint = Paint()..style = PaintingStyle.stroke;
      // A dark edge keeps the line visible on light stickers.
      canvas
        ..drawRRect(
          shape,
          paint
            ..color = Colors.black54
            ..strokeWidth = width + unit,
        )
        ..drawRRect(
          shape,
          paint
            ..color = color
            ..strokeWidth = width,
        );
    }

    for (var i = 0; i < 9; i++) {
      final box = Rect.fromLTWH(
        inset + (i % 3) * cell,
        inset + (i ~/ 3) * cell,
        cell,
        cell,
      ).deflate(cell * 0.08);
      final shape = RRect.fromRectAndRadius(box, Radius.circular(cell * 0.14));
      final isMiddle = i == 4;
      outline(
        shape,
        isMiddle
            ? middle
            : isFaceSeen
            ? Colors.lightGreenAccent
            : Colors.white,
        isMiddle
            ? unit * 2
            : isFaceSeen
            ? unit * 1.4
            : unit * 0.7,
      );
    }

    final bar = RRect.fromRectAndRadius(
      Rect.fromLTWH(inset, inset * 0.3, 3 * cell, inset * 0.4),
      Radius.circular(inset),
    );
    outline(bar, Colors.white, unit * 0.5);
    canvas.drawRRect(bar, Paint()..color = top);
  }

  @override
  bool shouldRepaint(_GuidePainter oldDelegate) =>
      middle != oldDelegate.middle ||
      top != oldDelegate.top ||
      isFaceSeen != oldDelegate.isFaceSeen;
}
