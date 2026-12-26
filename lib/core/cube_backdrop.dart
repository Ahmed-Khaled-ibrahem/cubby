import 'package:material_ui/material_ui.dart';

/// The soft glow that every screen with a cube is drawn on.
class CubeBackdrop extends StatelessWidget {
  const CubeBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: const Alignment(0, -0.2),
          radius: 1.1,
          colors: [colors.surfaceContainerHighest, colors.surface],
        ),
      ),
      child: child,
    );
  }
}
