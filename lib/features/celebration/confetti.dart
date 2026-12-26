import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// One piece of confetti. Lengths are fractions of the painted size.
class ConfettiPiece {
  ConfettiPiece.random(Random random, List<Color> colors)
    : color = colors[random.nextInt(colors.length)],
      _sideways = (random.nextDouble() - 0.5) * 1.5,
      _upwards = 0.5 + random.nextDouble() * 0.8,
      _spin = (random.nextDouble() - 0.5) * 24,
      _size = 7 + random.nextDouble() * 6;

  static const _gravity = 1.9;

  final Color color;
  final double _sideways;
  final double _upwards;
  final double _spin;
  final double _size;

  void paint(Canvas canvas, Size area, double seconds, double opacity) {
    final x = 0.5 + _sideways * (1 - exp(-1.6 * seconds)) / 1.6;
    final y = 0.45 - _upwards * seconds + _gravity * seconds * seconds / 2;
    canvas
      ..save()
      ..translate(x * area.width, y * area.height)
      ..rotate(_spin * seconds)
      // Looks like a flat piece that tumbles.
      ..scale(1, cos(_spin * seconds * 0.7))
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: _size, height: _size),
          const Radius.circular(2),
        ),
        Paint()..color = color.withValues(alpha: opacity),
      )
      ..restore();
  }
}

/// Throws [pieces] up from the middle and lets them fall.
class ConfettiPainter extends CustomPainter {
  ConfettiPainter(this.pieces, this.animation, {required this.seconds})
    : super(repaint: animation);

  final List<ConfettiPiece> pieces;

  /// Runs from 0 to 1 in [seconds].
  final Animation<double> animation;
  final double seconds;

  @override
  void paint(Canvas canvas, Size size) {
    if (!animation.isAnimating) return;
    final progress = animation.value;
    final opacity = min(1.0, (1 - progress) * 4);
    canvas.clipRect(Offset.zero & size);
    for (final piece in pieces) {
      piece.paint(canvas, size, progress * seconds, opacity);
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) =>
      pieces != oldDelegate.pieces;
}
