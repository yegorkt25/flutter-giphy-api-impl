import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'network_connectivity_service.dart';
import 'network_state.dart';
import 'network_status.dart' as connectivity;

class NetworkCubit extends Cubit<NetworkState> {
  final NetworkConnectivityService _connectivity;

  NetworkCubit({required this._connectivity})
    : super(const NetworkOnlineState());

  StreamSubscription<connectivity.NetworkStatus>? _subscription;

  Future<void> start() async {
    final connected = await _connectivity.isConnected;
    emit(connected ? const NetworkOnlineState() : const NetworkOfflineState());

    _subscription = _connectivity.onStatusChanged.listen((status) {
      switch (status) {
        case connectivity.NetworkOnline():
          emit(const NetworkOnlineState());
        case connectivity.NetworkOffline():
          emit(const NetworkOfflineState());
      }
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
