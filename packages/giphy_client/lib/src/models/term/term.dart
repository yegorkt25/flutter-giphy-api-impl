class Term {
  final String? name;

  const Term({this.name});

  factory Term.fromJson(Map<String, dynamic> json) {
    return Term(name: json['name']);
  }
}
