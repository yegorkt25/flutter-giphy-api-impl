class GifImageRendition {
  final String? url;
  final String? width;
  final String? height;
  final String? size;

  const GifImageRendition({this.url, this.width, this.height, this.size});

  factory GifImageRendition.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const GifImageRendition();
    }

    return GifImageRendition(
      url: json['url'],
      width: json['width'],
      height: json['height'],
      size: json['size'],
    );
  }
}
