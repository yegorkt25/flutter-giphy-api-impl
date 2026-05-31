import 'package:giphy_client/giphy_client.dart';
import 'package:test/test.dart';

void main() {
  group('ApiResult', () {
    test('ApiSuccess reports isSuccess', () {
      const result = ApiSuccess('data');

      expect(result.isSuccess, isTrue);
      expect(result.isFailure, isFalse);
      expect(result.data, 'data');
    });

    test('ApiFailure reports isFailure', () {
      const result = ApiFailure<String>(
        ApiError(message: 'failed', statusCode: 500),
      );

      expect(result.isSuccess, isFalse);
      expect(result.isFailure, isTrue);
      expect(result.error.message, 'failed');
      expect(result.error.statusCode, 500);
    });
  });

  group('ApiError', () {
    test('toString includes statusCode and message', () {
      const error = ApiError(message: 'Not found', statusCode: 404);

      expect(error.toString(), 'ApiError(statusCode: 404, message: Not found)');
    });
  });
}
