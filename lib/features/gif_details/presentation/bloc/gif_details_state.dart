import 'package:giphy_client/giphy_client.dart';

sealed class GifDetailsState {
  const GifDetailsState();
}

final class GifDetailsInitial extends GifDetailsState {
  const GifDetailsInitial();
}

final class GifDetailsLoading extends GifDetailsState {
  const GifDetailsLoading();
}

final class GifDetailsLoaded extends GifDetailsState {
  final Gif gif;

  const GifDetailsLoaded({required this.gif});
}

final class GifDetailsError extends GifDetailsState {
  final ApiError error;

  const GifDetailsError({required this.error});
}
