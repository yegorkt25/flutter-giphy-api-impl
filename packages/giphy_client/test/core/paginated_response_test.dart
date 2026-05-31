import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

void main() {
  group('PaginatedResponse', () {
    test('hasMore is true when more items remain', () {
      const response = PaginatedResponse<String>(
        data: ['a'],
        pagination: Pagination(offset: 0, count: 25, totalCount: 100),
        meta: Meta(status: 200),
      );

      expect(response.hasMore, isTrue);
      expect(response.nextOffset, 25);
    });

    test('hasMore is false at end of results', () {
      const response = PaginatedResponse<String>(
        data: ['a'],
        pagination: Pagination(offset: 75, count: 25, totalCount: 100),
        meta: Meta(status: 200),
      );

      expect(response.hasMore, isFalse);
      expect(response.nextOffset, 100);
    });
  });
}
