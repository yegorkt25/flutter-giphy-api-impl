import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giphy_client/giphy_client.dart';
import '../../data/repositories/trending_repository.dart';
import 'trending_state.dart';
import 'trending_event.dart';

class TrendingBloc extends Bloc<TrendingEvent, TrendingState> {
  final TrendingRepository repository;

  TrendingBloc({required this.repository}) : super(const TrendingInitial()) {
    on<FetchTrendingGifs>(_onFetchTrendingGifs);
  }

  Future<void> _onFetchTrendingGifs(
    FetchTrendingGifs event,
    Emitter<TrendingState> emit,
  ) async {
    final result = await repository.getTrandingGifs();

    switch (result) {
      case ApiSuccess(:final data):
        emit(TrendingLoaded(gifs: data));
      case ApiFailure(:final error):
        emit(TrendingError(message: error.message));
    }
  }
}
