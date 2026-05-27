import 'gif_image_rendition.dart';

class GifImages {
  final GifImageRendition? original;
  final GifImageRendition? fixedHeight;
  final GifImageRendition? fixedWidth;
  final GifImageRendition? previewGif;
  final GifImageRendition? downsized;

  const GifImages({
    this.original,
    this.fixedHeight,
    this.fixedWidth,
    this.previewGif,
    this.downsized,
  });

  factory GifImages.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const GifImages();
    }

    return GifImages(
      original: GifImageRendition.fromJson(json['original']),
      fixedHeight: GifImageRendition.fromJson(json['fixed_height']),
      fixedWidth: GifImageRendition.fromJson(json['fixed_width']),
      previewGif: GifImageRendition.fromJson(json['preview_gif']),
      downsized: GifImageRendition.fromJson(json['downsized']),
    );
  }
}
