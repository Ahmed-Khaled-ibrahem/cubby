import 'package:material_ui/material_ui.dart';

import '../../cube/cube.dart';
import '../../l10n/cube_texts.dart';
import '../../l10n/generated/app_localizations.dart';

/// The six colors to paint with, each showing how many stickers it still
/// needs.
class ColorPalette extends StatelessWidget {
  const ColorPalette({
    super.key,
    required this.colors,
    required this.cube,
    required this.selected,
    required this.onSelected,
  });

  final Map<CubeFace, Color> colors;
  final Cube cube;
  final CubeFace selected;
  final ValueChanged<CubeFace> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [
        for (final MapEntry(key: face, value: color) in colors.entries)
          Flexible(
            child: _Swatch(
              color: color,
              name: AppLocalizations.of(context).colorName(face),
              remaining: 9 - cube.count(face),
              isSelected: face == selected,
              onTap: () => onSelected(face),
            ),
          ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.name,
    required this.remaining,
    required this.isSelected,
    required this.onTap,
  });

  final Color color;
  final String name;

  /// Negative when the color was used too often.
  final int remaining;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark =
        ThemeData.estimateBrightnessForColor(color) == Brightness.dark;
    final foreground = isDark ? Colors.white : Colors.black87;
    return Semantics(
      button: true,
      selected: isSelected,
      label: name,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          constraints: const BoxConstraints(maxWidth: 52),
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(isSelected ? 26 : 12),
            border: Border.all(
              color: isSelected ? scheme.primary : scheme.outlineVariant,
              width: isSelected ? 4 : 1,
            ),
          ),
          child: remaining == 0
              ? Icon(Icons.check, color: foreground)
              : Text(
                  '$remaining',
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    color: foreground,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}
