import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

import 'network_connectivity_service.dart';
import 'network_status.dart';

class ConnectivityPlusService implements NetworkConnectivityService {
  ConnectivityPlusService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  final _controller = StreamController<NetworkStatus>.broadcast();

  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool _initialized = false;

  void _ensureInitialized() {
    if (_initialized) return;
    _initialized = true;

    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _controller.add(_mapResults(results));
    });
  }

  NetworkStatus _mapResults(List<ConnectivityResult> results) {
    if (results.isEmpty || results.every((r) => r == ConnectivityResult.none)) {
      return const NetworkOffline();
    }
    return const NetworkOnline();
  }

  @override
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return results.isNotEmpty &&
        !results.every((r) => r == ConnectivityResult.none);
  }

  @override
  Stream<NetworkStatus> get onStatusChanged {
    _ensureInitialized();
    return _controller.stream;
  }

  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}
