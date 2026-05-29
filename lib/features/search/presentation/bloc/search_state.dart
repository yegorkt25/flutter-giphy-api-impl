import 'package:giphy_client/giphy_client.dart';

sealed class SearchState {
  final String query;

  const SearchState({required this.query});
}

final class SearchInitial extends SearchState {
  const SearchInitial() : super(query: '');
}

final class SearchTyping extends SearchState {
  const SearchTyping({required super.query});
}

final class SearchLoading extends SearchState {
  const SearchLoading({required super.query});
}

final class SearchLoaded extends SearchState {
  final List<Gif> gifs;
  final bool hasReachedEnd;
  final int offset;

  const SearchLoaded({
    required super.query,
    required this.gifs,
    required this.hasReachedEnd,
    required this.offset,
  });

  SearchLoaded copyWith({
    String? query,
    List<Gif>? gifs,
    bool? hasReachedEnd,
    int? offset,
  }) {
    return SearchLoaded(
      query: query ?? this.query,
      gifs: gifs ?? this.gifs,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      offset: offset ?? this.offset,
    );
  }
}

final class SearchEmpty extends SearchState {
  const SearchEmpty({required super.query});
}

final class SearchError extends SearchState {
  final String message;

  const SearchError({required super.query, required this.message});
}
