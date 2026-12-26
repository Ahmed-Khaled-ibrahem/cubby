import '../cube.dart';
import 'lab_color.dart';

/// Works out which cube color each of 54 photographed stickers has.
///
/// The colors are compared with the cube's own centers instead of fixed
/// values, which copes with different lighting and sticker shades. Each color
/// is given to exactly nine stickers, which settles close calls between, for
/// example, red and orange.
///
/// [samples] is indexed like [Facelet.all].
Cube matchColors(List<LabColor> samples) {
  var references = _firstReferences(samples);
  var stickers = _assign(samples, references);
  // The average of nine stickers is a better reference than one center.
  for (var round = 0; round < 4; round++) {
    references = {
      for (final color in CubeFace.values)
        color: LabColor.average([
          for (var i = 0; i < samples.length; i++)
            if (stickers[i] == color) samples[i],
        ]),
    };
    stickers = _assign(samples, references);
  }
  return Cube(stickers);
}

Map<CubeFace, LabColor> _firstReferences(List<LabColor> samples) {
  // The white center often carries a logo, so take the least colorful stickers
  // instead.
  final byChroma = List.of(samples)
    ..sort((a, b) => a.chroma.compareTo(b.chroma));
  return {
    for (final face in CubeFace.values)
      face: face == CubeFace.u
          ? LabColor.average(byChroma.take(8))
          : samples[Facelet.firstOf(face) + 4],
  };
}

/// Gives every color to nine stickers, keeping the total distance to
/// [references] small. Centers keep their own color.
List<CubeFace> _assign(
  List<LabColor> samples,
  Map<CubeFace, LabColor> references,
) {
  double distance(int sticker, CubeFace color) =>
      samples[sticker].distanceTo(references[color]!);

  final open = [
    for (var i = 0; i < samples.length; i++)
      if (!Cube.isCenter(i)) i,
  ];
  final pairs = [
    for (final sticker in open)
      for (final color in CubeFace.values)
        (sticker, color, distance(sticker, color)),
  ]..sort((a, b) => a.$3.compareTo(b.$3));

  // Closest pairs first.
  final left = {for (final color in CubeFace.values) color: 8};
  final result = List<CubeFace?>.generate(
    samples.length,
    (i) => Cube.isCenter(i) ? CubeFace.values[i ~/ 9] : null,
  );
  for (final (sticker, color, _) in pairs) {
    if (result[sticker] != null || left[color] == 0) continue;
    result[sticker] = color;
    left[color] = left[color]! - 1;
  }
  final stickers = result.cast<CubeFace>().toList();

  // Then swap two stickers' colors wherever that is a better fit.
  var improved = true;
  while (improved) {
    improved = false;
    for (final i in open) {
      for (final j in open) {
        final (a, b) = (stickers[i], stickers[j]);
        if (a == b) continue;
        final now = distance(i, a) + distance(j, b);
        final swapped = distance(i, b) + distance(j, a);
        if (swapped > now - 1e-6) continue;
        stickers[i] = b;
        stickers[j] = a;
        improved = true;
      }
    }
  }
  return stickers;
}
