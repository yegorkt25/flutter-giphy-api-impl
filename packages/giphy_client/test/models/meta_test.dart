import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

void main() {
  group('Meta', () {
    test('fromJson maps all fields', () {
      final meta = Meta.fromJson({
        'msg': 'OK',
        'status': 200,
        'response_id': 'xyz',
      });

      expect(meta.msg, 'OK');
      expect(meta.status, 200);
      expect(meta.responseId, 'xyz');
    });
  });
}
