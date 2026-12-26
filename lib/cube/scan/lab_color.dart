import 'dart:math';

/// A color in CIELAB, where distances are close to how different two colors
/// look.
class LabColor {
  const LabColor(this.lightness, this.a, this.b);

  /// Converts sRGB channels from 0 to 255.
  factory LabColor.fromRgb(int red, int green, int blue) {
    final r = _linear(red);
    final g = _linear(green);
    final b = _linear(blue);
    // Relative to the D65 white point.
    final x = _curve((0.4124 * r + 0.3576 * g + 0.1805 * b) / 0.9505);
    final y = _curve(0.2126 * r + 0.7152 * g + 0.0722 * b);
    final z = _curve((0.0193 * r + 0.1192 * g + 0.9505 * b) / 1.089);
    return LabColor(116 * y - 16, 500 * (x - y), 200 * (y - z));
  }

  factory LabColor.average(Iterable<LabColor> colors) {
    var lightness = 0.0, a = 0.0, b = 0.0;
    for (final color in colors) {
      lightness += color.lightness;
      a += color.a;
      b += color.b;
    }
    final count = colors.length;
    return LabColor(lightness / count, a / count, b / count);
  }

  /// Brightness changes a lot between photos, so it counts for less than hue.
  static const _lightnessWeight = 0.4;

  final double lightness;
  final double a;
  final double b;

  /// How colorful this is. Zero for grays.
  double get chroma => sqrt(a * a + b * b);

  /// The kind of color as an angle in degrees, whatever its strength.
  double get hue => atan2(b, a) * 180 / pi;

  /// The angle between two hues, from 0 to 180.
  double hueDifferenceTo(LabColor other) {
    final difference = (hue - other.hue).abs();
    return min(difference, 360 - difference);
  }

  double distanceTo(LabColor other) {
    final dl = (lightness - other.lightness) * _lightnessWeight;
    final da = a - other.a;
    final db = b - other.b;
    return sqrt(dl * dl + da * da + db * db);
  }

  static double _linear(int channel) {
    final value = channel / 255;
    return value <= 0.04045
        ? value / 12.92
        : pow((value + 0.055) / 1.055, 2.4).toDouble();
  }

  static double _curve(double t) =>
      t > 0.008856 ? pow(t, 1 / 3).toDouble() : 7.787 * t + 16 / 116;
}
