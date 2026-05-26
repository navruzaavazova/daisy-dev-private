import 'package:network/network.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkInfoServiceImpl implements NetworkInfoService {
  const NetworkInfoServiceImpl(this.connectivity);

  final Connectivity connectivity;

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    return !result.contains(ConnectivityResult.none);
  }

  @override
  Stream<bool> get listener =>
      connectivity.onConnectivityChanged.asyncMap<bool>(
        (event) => !event.contains(ConnectivityResult.none),
      );
}
