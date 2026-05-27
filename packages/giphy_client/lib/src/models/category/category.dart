import '../gif/gif.dart';
import 'subcategory.dart';

class Category {
  final String? name;
  final String? nameEncoded;
  final List<Subcategory> subcategories;
  final Gif? gif;

  const Category({
    this.name,
    this.nameEncoded,
    this.subcategories = const [],
    this.gif,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['name'],
      nameEncoded: json['name_encoded'],
      subcategories:
          (json['subcategories'] as List<dynamic>?)
              ?.map((e) => Subcategory.fromJson(e))
              .toList() ??
          [],
      gif: json['gif'] != null ? Gif.fromJson(json['gif']) : null,
    );
  }
}
