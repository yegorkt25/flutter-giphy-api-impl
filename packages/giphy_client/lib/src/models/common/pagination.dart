class Pagination {
  final int offset;
  final int totalCount;
  final int count;

  const Pagination({
    required this.offset,
    required this.totalCount,
    required this.count,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      offset: json['offset'] ?? 0,
      totalCount: json['total_count'] ?? 0,
      count: json['count'] ?? 0,
    );
  }
}
