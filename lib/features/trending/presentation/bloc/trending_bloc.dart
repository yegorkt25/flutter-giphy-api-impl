import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giphy_client/giphy_client.dart';
import '../../data/repositories/trending_repository.dart';
import 'trending_state.dart';
import 'trending_event.dart';

class TrendingBloc extends Bloc<TrendingEvent, TrendingState> {
  final TrendingRepository repository;

  TrendingBloc({required this.repository}) : super(const TrendingInitial()) {
    on<FetchInitialTrendingGifs>(_onInitial);
    on<FetchMoreTrendingGifs>(_onLoadMore);
  }

  static const _limit = 25;

  Future<void> _onInitial(
    FetchInitialTrendingGifs event,
    Emitter<TrendingState> emit,
  ) async {
    print('\x1B[41m\x1B[37m LOADING INITIALS \x1B[0m');

    final result = await repository.getTrandingGifs(offset: 0, limit: _limit);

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
        emit(TrendingError(message: error.message));
    }
  }

  Future<void> _onLoadMore(
    FetchMoreTrendingGifs event,
    Emitter<TrendingState> emit,
  ) async {
    print('\x1B[41m\x1B[37m LOADING MORE \x1B[0m');
    final currentState = state;

    if (currentState is! TrendingLoaded) return;
    if (currentState.hasReachedEnd) return;

    final result = await repository.getTrandingGifs(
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
      case ApiFailure(:final error):
        emit(TrendingError(message: error.message));
    }
  }
}
