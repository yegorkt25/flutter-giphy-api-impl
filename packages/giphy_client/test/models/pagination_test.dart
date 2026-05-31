import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

void main() {
  group('Pagination', () {
    test('fromJson maps all fields', () {
      final pagination = Pagination.fromJson({
        'offset': 10,
        'total_count': 200,
        'count': 25,
      });

      expect(pagination.offset, 10);
      expect(pagination.totalCount, 200);
      expect(pagination.count, 25);
    });

    test('fromJson defaults missing keys to zero', () {
      final pagination = Pagination.fromJson({});

      expect(pagination.offset, 0);
      expect(pagination.totalCount, 0);
      expect(pagination.count, 0);
    });
  });
}
