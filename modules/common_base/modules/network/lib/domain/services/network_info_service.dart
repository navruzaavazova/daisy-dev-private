abstract interface class NetworkInfoService {
  Future<bool> get isConnected;

  Stream<bool> get listener;
}
