import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../cube/cube.dart';
import '../../l10n/cube_texts.dart';

/// All turns of a solution in notation, scrolling to keep the current one in
/// the middle.
class TurnStrip extends StatefulWidget {
  const TurnStrip({super.key, required this.turns, required this.position});

  final List<LayerTurn> turns;
  final int position;

  @override
  State<TurnStrip> createState() => _TurnStripState();
}

class _TurnStripState extends State<TurnStrip> {
  static const _itemWidth = 48.0;

  final ScrollController _scroll = ScrollController();

  @override
  void didUpdateWidget(TurnStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.position == oldWidget.position || !_scroll.hasClients) return;
    final position = _scroll.position;
    final centered =
        (widget.position + 0.5) * _itemWidth - position.viewportDimension / 2;
    _scroll.animateTo(
      min(max(centered, 0), position.maxScrollExtent),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    // Cube notation is read from left to right in every language.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        height: 44,
        child: ListView.builder(
          controller: _scroll,
          scrollDirection: Axis.horizontal,
          itemExtent: _itemWidth,
          itemCount: widget.turns.length,
          itemBuilder: (context, index) {
            final turn = widget.turns[index];
            final isCurrent = index == widget.position;
            final isDone = index < widget.position;
            return Container(
              margin: const EdgeInsets.all(3),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isCurrent ? colors.primary : colors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                turnNotation(turn.face!, turn.clockwiseQuarters),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isCurrent
                      ? colors.onPrimary
                      : isDone
                      ? colors.outline
                      : colors.onSurface,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
