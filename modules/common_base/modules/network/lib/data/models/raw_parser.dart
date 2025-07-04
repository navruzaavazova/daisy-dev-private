import 'package:network/network.dart';

class RawParser<T> implements DataParser<T> {
  RawParser(this._converter);

  final T Function(String data) _converter;

  @override
  T parse(data) {
    try {
      return _converter(data as String);
    } catch (e, s) {
      throw ParseError(
        e,
        s,
      );
    }
  }
}
