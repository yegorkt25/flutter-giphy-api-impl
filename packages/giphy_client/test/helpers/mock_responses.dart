import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';

void stubGifList(
  DioAdapter adapter, {
  required String path,
  required Map<String, dynamic> body,
}) {
  adapter.onGet(path, (server) => server.reply(200, body));
}

void stubSingleGif(
  DioAdapter adapter, {
  required String path,
  required Map<String, dynamic> body,
}) {
  adapter.onGet(path, (server) => server.reply(200, body));
}

void stubDioError(
  DioAdapter adapter, {
  required String path,
  int statusCode = 500,
}) {
  adapter.onGet(
    path,
    (server) => server.reply(statusCode, <String, dynamic>{}),
  );
}

void stubMalformedList(DioAdapter adapter, {required String path}) {
  adapter.onGet(
    path,
    (server) => server.reply(200, <String, dynamic>{'data': 'not-a-list'}),
  );
}

void stubMissingData(DioAdapter adapter, {required String path}) {
  adapter.onGet(
    path,
    (server) => server.reply(200, <String, dynamic>{'meta': <String, dynamic>{}}),
  );
}

/// Query parameters from the last GET request whose path contains [path].
Map<String, dynamic>? lastGetQueryParams(
  List<RequestOptions> capturedRequests,
  String path,
) {
  final matches = capturedRequests.where(
    (options) => options.method == 'GET' && options.path.contains(path),
  );
  if (matches.isEmpty) return null;
  return matches.last.queryParameters;
}

// Follow-up: stub categories, autocomplete, relatedTags, trendingSearches here.
