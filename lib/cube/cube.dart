import 'dart:math';

/// The six faces, in the order used by the standard facelet string (URFDLB).
enum CubeFace { u, r, f, d, l, b }

/// A point or direction on the cube's integer grid.
///
/// The cube is centered on the origin: +x is right, +y is up and +z is front.
typedef GridVector = (int x, int y, int z);

extension GridVectorAxes on GridVector {
  int operator [](int axis) => switch (axis) {
    0 => $1,
    1 => $2,
    _ => $3,
  };

  /// Turned a quarter around [axis], counter-clockwise when looking from the
  /// positive end of the axis towards the origin.
  GridVector quarterTurned(int axis) => switch (axis) {
    0 => ($1, -$3, $2),
    1 => ($3, $2, -$1),
    _ => (-$2, $1, $3),
  };
}

/// A turn of one layer, or of the whole cube.
///
/// [axis] is 0, 1 or 2 for x, y or z and [layer] is -1, 0 or 1 along it, or
/// null for all three.
/// [quarters] counts quarter turns in the direction of
/// [GridVectorAxes.quarterTurned].
class LayerTurn {
  const LayerTurn(this.axis, this.layer, this.quarters);

  const LayerTurn.wholeCube(this.axis, this.quarters) : layer = null;

  /// A clockwise turn of [face], as seen when looking at it.
  factory LayerTurn.face(CubeFace face, {int clockwise = 1}) => switch (face) {
    CubeFace.u => LayerTurn(1, 1, -clockwise),
    CubeFace.d => LayerTurn(1, -1, clockwise),
    CubeFace.r => LayerTurn(0, 1, -clockwise),
    CubeFace.l => LayerTurn(0, -1, clockwise),
    CubeFace.f => LayerTurn(2, 1, -clockwise),
    CubeFace.b => LayerTurn(2, -1, clockwise),
  };

  final int axis;
  final int? layer;
  final int quarters;

  /// Reads a turn in the usual notation: `R`, `R'` or `R2` for a face, and `x`,
  /// `y` or `z` for the whole cube, which follow `R`, `U` and `F`.
  factory LayerTurn.parse(String notation) {
    final clockwise = switch (notation.substring(1)) {
      "'" => -1,
      '2' => 2,
      _ => 1,
    };
    final wholeCubeAxis = 'xyz'.indexOf(notation[0]);
    if (wholeCubeAxis >= 0) {
      return LayerTurn.wholeCube(wholeCubeAxis, -clockwise);
    }
    final face = CubeFace.values.byName(notation[0].toLowerCase());
    return LayerTurn.face(face, clockwise: clockwise);
  }

  bool get isWholeCube => layer == null;

  /// The face that turns, or null for a middle layer or the whole cube.
  CubeFace? get face => switch ((axis, layer)) {
    (0, 1) => CubeFace.r,
    (0, -1) => CubeFace.l,
    (1, 1) => CubeFace.u,
    (1, -1) => CubeFace.d,
    (2, 1) => CubeFace.f,
    (2, -1) => CubeFace.b,
    _ => null,
  };

  /// Clockwise quarter turns: 1, 2 or 3. As seen when looking at [face], or
  /// from the right, top or front for the whole cube.
  int get clockwiseQuarters => -(layer ?? 1) * quarters % 4;

  LayerTurn get inverse => withQuarters(-quarters);

  LayerTurn withQuarters(int value) => LayerTurn(axis, layer, value);
}

/// Where a sticker sits: the cubie's position and the way the sticker faces.
class Facelet {
  const Facelet(this.position, this.normal);

  final GridVector position;
  final GridVector normal;

  /// All 54 facelets. Each face takes nine in reading order, with the faces in
  /// [CubeFace] order.
  static final List<Facelet> all = List.unmodifiable([
    for (final face in CubeFace.values)
      for (var row = 0; row < 3; row++)
        for (var col = 0; col < 3; col++) _at(face, row, col),
  ]);

  /// The index in [all] of the first of the nine facelets of [face].
  static int firstOf(CubeFace face) => face.index * 9;

  /// The index in [all] of the facelet at [position] facing [normal].
  static int indexAt(GridVector position, GridVector normal) =>
      _indexOf[(position, normal)]!;

  static final Map<(GridVector, GridVector), int> _indexOf = {
    for (final (i, facelet) in all.indexed)
      (facelet.position, facelet.normal): i,
  };

  static Facelet _at(CubeFace face, int row, int col) => switch (face) {
    CubeFace.u => Facelet((col - 1, 1, row - 1), (0, 1, 0)),
    CubeFace.r => Facelet((1, 1 - row, 1 - col), (1, 0, 0)),
    CubeFace.f => Facelet((col - 1, 1 - row, 1), (0, 0, 1)),
    CubeFace.d => Facelet((col - 1, -1, 1 - row), (0, -1, 0)),
    CubeFace.l => Facelet((-1, 1 - row, col - 1), (-1, 0, 0)),
    CubeFace.b => Facelet((1 - col, 1 - row, -1), (0, 0, -1)),
  };
}

/// An immutable 3x3 cube: the color on each of its 54 facelets.
///
/// Colors are named after the face they belong to on a solved cube. A color is
/// null while it is not known yet, on a cube that is still being painted.
class Cube {
  Cube(List<CubeFace?> stickers)
    : assert(stickers.length == 54),
      stickers = List.unmodifiable(stickers);

  static final Cube solved = Cube([
    for (final face in CubeFace.values)
      for (var i = 0; i < 9; i++) face,
  ]);

  /// Only the centers have a color, held with white up and green in front.
  static final Cube unpainted = Cube([
    for (final face in CubeFace.values)
      for (var i = 0; i < 9; i++) i == _centerOffset ? face : null,
  ]);

  static const _centerOffset = 4;

  static bool isCenter(int index) => index % 9 == _centerOffset;

  /// Indexed like [Facelet.all].
  final List<CubeFace?> stickers;

  bool get isComplete => !stickers.contains(null);

  int count(CubeFace? color) => stickers.where((s) => s == color).length;

  Cube painted(int index, CubeFace? color) =>
      Cube(List.of(stickers)..[index] = color);

  /// Whether every face shows one color, however the whole cube is held.
  bool get isSolved {
    if (!isComplete) return false;
    for (var i = 0; i < 54; i++) {
      if (stickers[i] != stickers[i - i % 9]) return false;
    }
    return true;
  }

  Cube turned(LayerTurn turn) {
    var result = stickers;
    for (var i = 0; i < turn.quarters % 4; i++) {
      result = _quarterTurned(result, turn.axis, turn.layer);
    }
    return Cube(result);
  }

  static List<CubeFace?> _quarterTurned(
    List<CubeFace?> stickers,
    int axis,
    int? layer,
  ) {
    final sources = _sources[(axis, layer)] ??= _findSources(axis, layer);
    return [for (final source in sources) stickers[source]];
  }

  /// For every quarter turn used so far: where each sticker comes from.
  static final Map<(int axis, int? layer), List<int>> _sources = {};

  static List<int> _findSources(int axis, int? layer) {
    final sources = List.generate(54, (i) => i);
    for (final (i, facelet) in Facelet.all.indexed) {
      if (layer != null && facelet.position[axis] != layer) continue;
      final target = Facelet.indexAt(
        facelet.position.quarterTurned(axis),
        facelet.normal.quarterTurned(axis),
      );
      sources[target] = i;
    }
    return sources;
  }
}

/// Random face turns that never turn the same axis twice in a row.
List<LayerTurn> randomScramble({int length = 20, Random? random}) {
  final rng = random ?? Random();
  final turns = <LayerTurn>[];
  while (turns.length < length) {
    final face = CubeFace.values[rng.nextInt(6)];
    final turn = LayerTurn.face(
      face,
      clockwise: const [1, -1, 2][rng.nextInt(3)],
    );
    if (turns.isNotEmpty && turns.last.axis == turn.axis) continue;
    turns.add(turn);
  }
  return turns;
}
