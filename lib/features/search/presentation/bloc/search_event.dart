sealed class SearchEvent {
  const SearchEvent();
}

final class FetchInitialSearchResults extends SearchEvent {
  const FetchInitialSearchResults();
}

final class SearchQueryChanged extends SearchEvent {
  final String query;

  const SearchQueryChanged(this.query);
}

final class FetchSearchResults extends SearchEvent {
  final String query;

  const FetchSearchResults(this.query);
}

final class FetchMoreSearchResults extends SearchEvent {
  final String query;

  const FetchMoreSearchResults(this.query);
}

final class SearchScrollChanged extends SearchEvent {
  final double pixels;
  final double maxScrollExtent;

  const SearchScrollChanged({
    required this.pixels,
    required this.maxScrollExtent,
  });
}
