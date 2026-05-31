import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giphy_client/giphy_client.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../../../app/network/network_connectivity_service.dart';
import '../../../../app/network/offline_api_error.dart';
import '../../data/repositories/search_repository.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository repository;
  final NetworkConnectivityService network;

  SearchBloc({required this.repository, required this.network})
    : super(const SearchInitial()) {
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: _debounce(const Duration(milliseconds: 400)),
    );
    on<FetchSearchResults>(_onFetchSearchResults);
    on<FetchMoreSearchResults>(_onLoadMore);
    on<SearchScrollChanged>(_onSearchScrollChanged);
    on<FetchInitialSearchResults>(_onFetchInitialSearchResults);
  }

  bool _isFetchingMore = false;

  static const _limit = 25;

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    final query = event.query;

    if (query.isEmpty) {
      emit(const SearchEmpty(query: ''));
      return;
    }

    emit(SearchTyping(query: query));
    add(FetchSearchResults(query));
  }

  Future<void> _onFetchSearchResults(
    FetchSearchResults event,
    Emitter<SearchState> emit,
  ) async {
    final query = event.query;

    if (query.isEmpty) {
      emit(const SearchEmpty(query: ''));
      return;
    }

    if (!await network.isConnected) {
      emit(SearchError(query: query, error: offlineApiError()));
      return;
    }

    emit(SearchLoading(query: query));

    final ApiResult<List<Gif>> result = await repository.getGifsByQuery(
      query: query,
      limit: _limit,
      offset: 0,
    );

    switch (result) {
      case ApiSuccess(:final data):
        if (data.isEmpty) {
          emit(SearchEmpty(query: query));
        } else {
          emit(
            SearchLoaded(
              query: query,
              gifs: data,
              hasReachedEnd: data.length < _limit,
              offset: _limit,
            ),
          );
        }
      case ApiFailure(:final error):
        emit(SearchError(query: query, error: error));
    }
  }

  Future<void> _onLoadMore(
    FetchMoreSearchResults event,
    Emitter<SearchState> emit,
  ) async {
    if (_isFetchingMore) return;
    final currentState = state;

    if (currentState is! SearchLoaded) return;
    if (currentState.hasReachedEnd) return;

    _isFetchingMore = true;

    late final ApiResult<List<Gif>> result;

    if (event.query == '') {
      result = await repository.getTrendingGifs(
        limit: _limit,
        offset: currentState.offset,
      );
    } else {
      result = await repository.getGifsByQuery(
        query: event.query,
        limit: _limit,
        offset: currentState.offset,
      );
    }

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

  Future<void> _onSearchScrollChanged(
    SearchScrollChanged event,
    Emitter<SearchState> emit,
  ) async {
    final currentState = state;
    if (currentState is! SearchLoaded) return;

    if (currentState.hasReachedEnd) return;

    const threshold = 300.0;

    final shouldLoadMore = event.pixels >= event.maxScrollExtent - threshold;

    if (shouldLoadMore) {
      add(FetchMoreSearchResults(currentState.query));
    }
  }

  Future<void> _onFetchInitialSearchResults(
    FetchInitialSearchResults event,
    Emitter<SearchState> emit,
  ) async {
    if (!await network.isConnected) {
      emit(SearchError(query: '', error: offlineApiError()));
      return;
    }

    final ApiResult<List<Gif>> result = await repository.getTrendingGifs(
      limit: _limit,
      offset: 0,
    );

    switch (result) {
      case ApiSuccess(:final data):
        emit(
          SearchLoaded(
            query: '',
            gifs: data,
            hasReachedEnd: data.length < _limit,
            offset: _limit,
          ),
        );
      case ApiFailure(:final error):
        emit(SearchError(query: '', error: error));
    }
  }
}

EventTransformer<T> _debounce<T>(Duration duration) {
  return (events, mapper) {
    return events.debounce(duration).switchMap(mapper);
  };
}
