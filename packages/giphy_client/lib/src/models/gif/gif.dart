import 'gif_images.dart';

class Gif {
  final String? type;
  final String? id;
  final String? slug;
  final String? url;
  final String? bitlyUrl;
  final String? embedUrl;
  final String? username;
  final String? source;
  final String? rating;
  final String? contentUrl;
  final String? sourceTld;
  final String? sourcePostUrl;
  final String? updateDatetime;
  final String? createDatetime;
  final String? importDatetime;
  final String? trendingDatetime;
  final GifImages? images;
  final String? title;
  final String? altText;
  final bool? isLowContrast;

  const Gif({
    this.type,
    this.id,
    this.slug,
    this.url,
    this.bitlyUrl,
    this.embedUrl,
    this.username,
    this.source,
    this.rating,
    this.contentUrl,
    this.sourceTld,
    this.sourcePostUrl,
    this.updateDatetime,
    this.createDatetime,
    this.importDatetime,
    this.trendingDatetime,
    this.images,
    this.title,
    this.altText,
    this.isLowContrast,
  });

  factory Gif.fromJson(Map<String, dynamic> json) {
    return Gif(
      type: json['type'],
      id: json['id'],
      slug: json['slug'],
      url: json['url'],
      bitlyUrl: json['bitly_url'],
      embedUrl: json['embed_url'],
      username: json['username'],
      source: json['source'],
      rating: json['rating'],
      contentUrl: json['content_url'],
      sourceTld: json['source_tld'],
      sourcePostUrl: json['source_post_url'],
      updateDatetime: json['update_datetime'],
      createDatetime: json['create_datetime'],
      importDatetime: json['import_datetime'],
      trendingDatetime: json['trending_datetime'],
      images: GifImages.fromJson(json['images']),
      title: json['title'],
      altText: json['alt_text'],
      isLowContrast: json['is_low_contrast'],
    );
  }
}
