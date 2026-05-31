import 'package:dio/dio.dart';
import 'package:giphy_client/src/client/endpoints.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

typedef TestDioSetup = ({
  Dio dio,
  DioAdapter adapter,
  List<RequestOptions> capturedRequests,
});

TestDioSetup createTestDio({String apiKey = 'test-key'}) {
  final capturedRequests = <RequestOptions>[];

  final dio = Dio(
    BaseOptions(
      baseUrl: GiphyEndpoints.baseUrl,
      queryParameters: {'api_key': apiKey},
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        capturedRequests.add(options);
        handler.next(options);
      },
    ),
  );

  final adapter = DioAdapter(dio: dio);
  return (dio: dio, adapter: adapter, capturedRequests: capturedRequests);
}
