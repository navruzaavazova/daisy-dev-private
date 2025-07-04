import 'package:network/network.dart';

class ListParser<T> implements DataParser<List<T>> {
  ListParser(
    this._converter, {
    this.forKey,
  });

  final T Function(Map<String, dynamic> data) _converter;
  final String? forKey;

  @override
  List<T> parse(data) {
    try {
      return forKey == null
          ? List<T>.from(
              data.map((json) => _converter(json as Map<String, dynamic>)),
            )
          : List<T>.from(data[forKey]
              .map((json) => _converter(json as Map<String, dynamic>)));
    } catch (e, s) {
      throw ParseError(
        e,
        s,
      );
    }
  }
}
