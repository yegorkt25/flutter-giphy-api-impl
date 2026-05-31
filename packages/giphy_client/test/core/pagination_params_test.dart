import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

void main() {
  group('PaginationParams', () {
    test('toQuery returns default limit and offset', () {
      const params = PaginationParams();

      expect(params.toQuery(), {'limit': 25, 'offset': 0});
    });

    test('toQuery returns custom limit and offset', () {
      const params = PaginationParams(limit: 10, offset: 50);

      expect(params.toQuery(), {'limit': 10, 'offset': 50});
    });

    test('nextPage increments offset by limit', () {
      const params = PaginationParams(limit: 10, offset: 0);

      final next = params.nextPage();
      expect(next.limit, 10);
      expect(next.offset, 10);
    });
  });
}
