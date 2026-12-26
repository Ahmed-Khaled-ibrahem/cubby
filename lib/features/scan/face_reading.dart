import 'dart:math';

import '../../cube/scan/lab_color.dart';
import 'pixel_source.dart';

/// What the 3x3 grid in the middle of an image shows.
class FaceReading {
  const FaceReading._(this._stickers, {required this.isFace});

  /// Free space around the grid, as a fraction of the square that is cut from
  /// the middle of the image. The camera preview shows the same square.
  static const gridInset = 0.12;

  /// How much of a grid cell is sampled, to stay clear of the sticker's edges.
  static const _sampledPart = 0.4;

  /// The largest difference between channels within one sticker, which can have
  /// soft reflections.
  static const _sameSticker = 36;

  /// The smallest difference between channels that shows a border.
  static const _border = 24;

  /// The median color of each cell, in reading order.
  final List<Rgb> _stickers;

  /// Whether the grid seems to be filled by a side of a cube: evenly colored
  /// stickers with visible borders between them.
  final bool isFace;

  List<LabColor> get colors => [
    for (final (r, g, b) in _stickers) LabColor.fromRgb(r, g, b),
  ];

  LabColor get middle => colors[4];

  /// How much the sticker that changed most differs from [other], from 0 to
  /// 255.
  int differenceTo(FaceReading other) => [
    for (var i = 0; i < 9; i++) _difference(_stickers[i], other._stickers[i]),
  ].reduce(max);

  /// Reads [image]. More [detail] is slower but ignores noise better.
  factory FaceReading.of(PixelSource image, {int detail = 20}) {
    final square = min(image.width, image.height);
    final cell = square * (1 - 2 * gridInset) / 3;
    final left = (image.width - square) / 2 + square * gridInset;
    final top = (image.height - square) / 2 + square * gridInset;
    // Positions are in cells from the grid's top left corner.
    Rgb at(double x, double y) =>
        image.at((left + x * cell).floor(), (top + y * cell).floor());

    final stickers = <Rgb>[];
    var evenStickers = 0; // The middle one isn't counted: it may have a logo.
    for (var i = 0; i < 9; i++) {
      final samples = [
        for (var row = 0; row <= detail; row++)
          for (var col = 0; col <= detail; col++)
            at(
              i % 3 + 0.5 + _sampledPart * (col / detail - 0.5),
              i ~/ 3 + 0.5 + _sampledPart * (row / detail - 0.5),
            ),
      ];
      final color = _median(samples);
      stickers.add(color);
      final same = samples.where((s) => _difference(s, color) < _sameSticker);
      if (i != 4 && same.length > samples.length * 0.75) evenStickers++;
    }
    return FaceReading._(
      stickers,
      isFace: evenStickers >= 7 && _borderCount(stickers, at) >= 11,
    );
  }

  /// How many of the 12 borders between stickers can be seen.
  static int _borderCount(
    List<Rgb> stickers,
    Rgb Function(double x, double y) at,
  ) {
    var count = 0;
    for (var line = 1; line < 3; line++) {
      for (var i = 0; i < 3; i++) {
        final beside = (stickers[i * 3 + line - 1], stickers[i * 3 + line]);
        final stacked = (stickers[(line - 1) * 3 + i], stickers[line * 3 + i]);
        if (_hasBorder(beside, (across, along) {
          return at(line + across, i + 0.5 + along);
        })) {
          count++;
        }
        if (_hasBorder(stacked, (across, along) {
          return at(i + 0.5 + along, line + across);
        })) {
          count++;
        }
      }
    }
    return count;
  }

  /// Whether two stickers differ, or have something else between them.
  static bool _hasBorder(
    (Rgb, Rgb) stickers,
    Rgb Function(double across, double along) at,
  ) {
    final (first, second) = stickers;
    if (_difference(first, second) > _border) return true;
    for (var across = -0.2; across <= 0.2; across += 0.02) {
      // A border is a line, while noise differs from point to point.
      final color = _median([
        for (var along = -0.24; along <= 0.24; along += 0.06) at(across, along),
      ]);
      if (_difference(color, first) > _border &&
          _difference(color, second) > _border) {
        return true;
      }
    }
    return false;
  }

  static int _difference(Rgb a, Rgb b) =>
      max((a.$1 - b.$1).abs(), max((a.$2 - b.$2).abs(), (a.$3 - b.$3).abs()));

  /// The median ignores small highlights, scratches and logos.
  static Rgb _median(List<Rgb> samples) {
    int middle(Iterable<int> values) =>
        (values.toList()..sort())[samples.length ~/ 2];
    return (
      middle(samples.map((s) => s.$1)),
      middle(samples.map((s) => s.$2)),
      middle(samples.map((s) => s.$3)),
    );
  }
}
