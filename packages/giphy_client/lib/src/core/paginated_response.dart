import '../models/common/meta.dart';
import '../models/common/pagination.dart';

class PaginatedResponse<T> {
  final List<T> data;
  final Pagination pagination;
  final Meta meta;

  const PaginatedResponse({
    required this.data,
    required this.pagination,
    required this.meta,
  });

  bool get hasMore {
    return pagination.offset + pagination.count < pagination.totalCount;
  }

  int get nextOffset {
    return pagination.offset + pagination.count;
  }
}
