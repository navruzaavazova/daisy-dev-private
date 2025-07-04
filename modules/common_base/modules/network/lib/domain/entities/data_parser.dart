// ignore_for_file: avoid-dynamic

abstract interface class DataParser<T> {
  T parse(dynamic data);
}
