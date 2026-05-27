class PaginationParams {
  final int limit;
  final int offset;

  const PaginationParams({this.limit = 25, this.offset = 0});

  Map<String, dynamic> toQuery() {
    return {'limit': limit, 'offset': offset};
  }

  PaginationParams nextPage() {
    return PaginationParams(limit: limit, offset: offset + limit);
  }
}
