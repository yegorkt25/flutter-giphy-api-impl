import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giphy_client/giphy_client.dart';

import '../../../../app/network/network_connectivity_service.dart';
import '../../../../app/network/offline_api_error.dart';
import '../../data/repositories/gif_details_repository.dart';
import 'gif_details_event.dart';
import 'gif_details_state.dart';

class GifDetailsBloc extends Bloc<GifDetailsEvent, GifDetailsState> {
  final GifDetailsRepository repository;
  final NetworkConnectivityService network;

  GifDetailsBloc({required this.repository, required this.network})
    : super(const GifDetailsInitial()) {
    on<LoadGifDetails>(_onLoadGifDetails);
    on<RefreshGifDetails>(_onRefreshGifDetails);
  }

  String? _gifId;

  Future<void> _onLoadGifDetails(
    LoadGifDetails event,
    Emitter<GifDetailsState> emit,
  ) async {
    _gifId = event.gifId;
    emit(const GifDetailsLoading());

    if (!await network.isConnected) {
      emit(GifDetailsError(error: offlineApiError()));
      return;
    }

    final result = await repository.getGifById(event.gifId);

    switch (result) {
      case ApiSuccess(:final data):
        emit(GifDetailsLoaded(gif: data));
      case ApiFailure(:final error):
        emit(GifDetailsError(error: error));
    }
  }

  void _onRefreshGifDetails(
    RefreshGifDetails event,
    Emitter<GifDetailsState> emit,
  ) {
    final gifId = _gifId;
    if (gifId == null) return;

    add(LoadGifDetails(gifId));
  }
}
