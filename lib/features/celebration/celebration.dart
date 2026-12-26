import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../settings/settings_cubit.dart';
import 'confetti.dart';

/// Celebrates over [child], with confetti and a sound, each time [isReached]
/// becomes true.
class Celebration extends StatefulWidget {
  const Celebration({super.key, required this.isReached, required this.child});

  final bool isReached;
  final Widget child;

  @override
  State<Celebration> createState() => _CelebrationState();
}

class _CelebrationState extends State<Celebration>
    with SingleTickerProviderStateMixin {
  static const _duration = Duration(milliseconds: 2400);
  static const _pieceCount = 90;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: _duration,
    // Someone who turned animations off gets no confetti at all, instead of
    // confetti in a hurry.
    animationBehavior: AnimationBehavior.preserve,
  );
  List<ConfettiPiece> _pieces = const [];

  @override
  void didUpdateWidget(Celebration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isReached == oldWidget.isReached) return;
    widget.isReached ? _celebrate() : _controller.reset();
  }

  void _celebrate() {
    final settings = context.read<SettingsCubit>().state;
    settings.feedback.goalReached();
    if (MediaQuery.disableAnimationsOf(context)) return;
    final random = Random();
    final colors = settings.look.colors.values.toList();
    _pieces = [
      for (var i = 0; i < _pieceCount; i++)
        ConfettiPiece.random(random, colors),
    ];
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned.fill(child: widget.child),
      Positioned.fill(
        child: IgnorePointer(
          child: RepaintBoundary(
            child: CustomPaint(
              painter: ConfettiPainter(
                _pieces,
                _controller,
                seconds: _duration.inMilliseconds / 1000,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
