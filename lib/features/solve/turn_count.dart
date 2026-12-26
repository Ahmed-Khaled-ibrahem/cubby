import 'package:material_ui/material_ui.dart';

/// A large, faint "2×" behind the cube: how many quarter turns to make, then
/// which one is being made.
class TurnCount extends StatelessWidget {
  const TurnCount(this.count, {super.key});

  /// Nothing is shown when null.
  final int? count;

  @override
  Widget build(BuildContext context) {
    final count = this.count;
    final theme = Theme.of(context);
    // The step's text already says this to screen readers.
    return ExcludeSemantics(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        ),
        child: count == null
            ? const SizedBox.shrink()
            : Text(
                '$count×',
                key: ValueKey(count),
                textDirection: TextDirection.ltr,
                textScaler: TextScaler.noScaling,
                style: theme.textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: theme.colorScheme.primary.withValues(alpha: 0.45),
                ),
              ),
      ),
    );
  }
}
