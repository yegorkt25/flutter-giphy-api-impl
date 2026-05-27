import 'package:giphy_client/giphy_client.dart';

sealed class TrendingState {
  const TrendingState();
}

final class TrendingInitial extends TrendingState {
  const TrendingInitial();
}

final class TrendingLoading extends TrendingState {
  const TrendingLoading();
}

final class TrendingLoaded extends TrendingState {
  final List<Gif> gifs;
  final bool hasReachedEnd;
  final int offset;

  const TrendingLoaded({
    required this.gifs,
    required this.hasReachedEnd,
    required this.offset,
  });

  TrendingLoaded copyWith({List<Gif>? gifs, bool? hasReachedEnd, int? offset}) {
    return TrendingLoaded(
      gifs: gifs ?? this.gifs,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      offset: offset ?? this.offset,
    );
  }
}

final class TrendingError extends TrendingState {
  final String message;

  const TrendingError({required this.message});
}
