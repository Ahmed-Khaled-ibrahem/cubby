typedef Rgb = (int red, int green, int blue);

/// An image whose pixels can be read, whatever its format.
abstract interface class PixelSource {
  int get width;
  int get height;

  Rgb at(int x, int y);
}

/// An image turned clockwise by a number of quarters.
class TurnedPixels implements PixelSource {
  const TurnedPixels(this._source, this._quarters);

  final PixelSource _source;
  final int _quarters;

  @override
  int get width => _quarters.isOdd ? _source.height : _source.width;

  @override
  int get height => _quarters.isOdd ? _source.width : _source.height;

  @override
  Rgb at(int x, int y) => switch (_quarters % 4) {
    1 => _source.at(y, _source.height - 1 - x),
    2 => _source.at(_source.width - 1 - x, _source.height - 1 - y),
    3 => _source.at(_source.width - 1 - y, x),
    _ => _source.at(x, y),
  };
}
