import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giphy_client/giphy_client.dart';

import '../../../../app/network/network_connectivity_service.dart';
import '../../../../app/network/offline_api_error.dart';
import '../../data/repositories/trending_repository.dart';
import 'trending_state.dart';
import 'trending_event.dart';

class TrendingBloc extends Bloc<TrendingEvent, TrendingState> {
  final TrendingRepository repository;
  final NetworkConnectivityService network;

  TrendingBloc({required this.repository, required this.network})
    : super(const TrendingInitial()) {
    on<FetchInitialTrendingGifs>(_onInitial);
    on<FetchMoreTrendingGifs>(_onLoadMore);
    on<TrendingScrollChanged>(_onTrendingScrollChanged);
  }

  bool _isFetchingMore = false;

  static const _limit = 25;

  Future<void> _onInitial(
    FetchInitialTrendingGifs event,
    Emitter<TrendingState> emit,
  ) async {
    if (!await network.isConnected) {
      emit(TrendingError(error: offlineApiError()));
      return;
    }

    final result = await repository.getTrendingGifs(offset: 0, limit: _limit);

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          TrendingLoaded(
            gifs: data,
            hasReachedEnd: data.length < _limit,
            offset: _limit,
          ),
        );
      case ApiFailure(:final error):
        emit(TrendingError(error: error));
    }
  }

  Future<void> _onLoadMore(
    FetchMoreTrendingGifs event,
    Emitter<TrendingState> emit,
  ) async {
    if (_isFetchingMore) return;
    final currentState = state;

    if (currentState is! TrendingLoaded) return;
    if (currentState.hasReachedEnd) return;

    _isFetchingMore = true;

    final result = await repository.getTrendingGifs(
      limit: _limit,
      offset: currentState.offset,
    );

    switch (result) {
      case ApiSuccess(:final data):
        final updatedList = [...currentState.gifs, ...data];

        emit(
          currentState.copyWith(
            gifs: updatedList,
            offset: currentState.offset + _limit,
            hasReachedEnd: data.length < _limit,
          ),
        );
      case ApiFailure():
        emit(currentState);
    }

    _isFetchingMore = false;
  }

  Future<void> _onTrendingScrollChanged(
    TrendingScrollChanged event,
    Emitter<TrendingState> emit,
  ) async {
    final currentState = state;
    if (currentState is! TrendingLoaded) return;

    if (currentState.hasReachedEnd) return;

    const threshold = 300.0;

    final shouldLoadMore = event.pixels >= event.maxScrollExtent - threshold;

    if (shouldLoadMore) {
      add(const FetchMoreTrendingGifs());
    }
  }
}
