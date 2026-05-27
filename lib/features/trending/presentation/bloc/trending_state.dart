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

  const TrendingLoaded({required this.gifs});
}

final class TrendingError extends TrendingState {
  final String message;

  const TrendingError({required this.message});
}
