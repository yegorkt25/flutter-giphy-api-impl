sealed class TrendingEvent {
  const TrendingEvent();
}

final class FetchInitialTrendingGifs extends TrendingEvent {
  const FetchInitialTrendingGifs();
}

final class FetchMoreTrendingGifs extends TrendingEvent {
  const FetchMoreTrendingGifs();
}

final class TrendingScrollChanged extends TrendingEvent {
  final double pixels;
  final double maxScrollExtent;

  const TrendingScrollChanged({
    required this.pixels,
    required this.maxScrollExtent,
  });
}
