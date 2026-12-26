import 'dart:ui';

import '../cube/cube.dart';

/// The styles the 3D cube can be drawn in.
enum CubeLook {
  glossy(
    bodyColor: Color(0xFF15161A),
    bodyRoughness: 0.42,
    edgeRadius: 0.1,
    tileRoughness: 0.24,
    tileSize: 0.84,
    tileCornerRadius: 0.15,
    tileHeight: 0.035,
    tileBevel: 0.028,
    colors: {
      CubeFace.u: Color(0xFFF4F5F7),
      CubeFace.r: Color(0xFFD0142C),
      CubeFace.f: Color(0xFF0B9B4A),
      CubeFace.d: Color(0xFFFFD000),
      CubeFace.l: Color(0xFFFF6A00),
      CubeFace.b: Color(0xFF0B51C5),
    },
  ),
  matte(
    bodyColor: Color(0xFF2B2D33),
    bodyRoughness: 0.95,
    edgeRadius: 0.05,
    tileRoughness: 0.9,
    tileSize: 0.9,
    tileCornerRadius: 0.06,
    tileHeight: 0.014,
    tileBevel: 0.01,
    colors: {
      CubeFace.u: Color(0xFFECEAE4),
      CubeFace.r: Color(0xFFB83A44),
      CubeFace.f: Color(0xFF3F8F63),
      CubeFace.d: Color(0xFFE8C145),
      CubeFace.l: Color(0xFFE07B39),
      CubeFace.b: Color(0xFF3B66A8),
    },
  ),
  cartoon(
    bodyColor: Color(0xFF3A2E5C),
    bodyRoughness: 0.6,
    edgeRadius: 0.2,
    tileRoughness: 0.45,
    tileSize: 0.78,
    tileCornerRadius: 0.27,
    tileHeight: 0.1,
    tileBevel: 0.09,
    colors: {
      CubeFace.u: Color(0xFFFFFFFF),
      CubeFace.r: Color(0xFFF5264F),
      CubeFace.f: Color(0xFF1FCB5F),
      CubeFace.d: Color(0xFFFFE11A),
      CubeFace.l: Color(0xFFFF8412),
      CubeFace.b: Color(0xFF1C86FF),
    },
  );

  const CubeLook({
    required this.bodyColor,
    required this.bodyRoughness,
    required this.edgeRadius,
    required this.tileRoughness,
    required this.tileSize,
    required this.tileCornerRadius,
    required this.tileHeight,
    required this.tileBevel,
    required this.colors,
  });

  /// Stickers whose color isn't known yet.
  static const unknownColor = Color(0xFF7C808A);

  // Sizes are relative to one cubie, which is one unit wide.
  final Color bodyColor;
  final double bodyRoughness;
  final double edgeRadius;
  final double tileRoughness;
  final double tileSize;
  final double tileCornerRadius;
  final double tileHeight;
  final double tileBevel;
  final Map<CubeFace, Color> colors;
}
