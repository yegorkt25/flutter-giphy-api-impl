sealed class TrendingEvent {
  const TrendingEvent();
}

final class FetchInitialTrendingGifs extends TrendingEvent {
  const FetchInitialTrendingGifs();
}

final class FetchMoreTrendingGifs extends TrendingEvent {
  const FetchMoreTrendingGifs();
}
