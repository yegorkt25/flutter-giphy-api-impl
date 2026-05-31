sealed class GifDetailsEvent {
  const GifDetailsEvent();
}

final class LoadGifDetails extends GifDetailsEvent {
  final String gifId;

  const LoadGifDetails(this.gifId);
}

final class RefreshGifDetails extends GifDetailsEvent {
  const RefreshGifDetails();
}
