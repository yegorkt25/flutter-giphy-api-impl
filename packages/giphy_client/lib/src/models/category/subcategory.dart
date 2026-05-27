class Subcategory {
  final String? name;
  final String? nameEncoded;

  const Subcategory({this.name, this.nameEncoded});

  factory Subcategory.fromJson(Map<String, dynamic> json) {
    return Subcategory(name: json['name'], nameEncoded: json['name_encoded']);
  }
}
