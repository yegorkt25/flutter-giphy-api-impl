import 'network_status.dart';

abstract class NetworkConnectivityService {
  Future<bool> get isConnected;

  Stream<NetworkStatus> get onStatusChanged;
}
