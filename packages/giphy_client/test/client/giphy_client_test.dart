import 'package:giphy_client/giphy_client.dart';
import 'package:giphy_client/src/client/endpoints.dart';
import 'package:test/test.dart';

import '../helpers/dio_test_client.dart';
import '../helpers/fixture_reader.dart';
import '../helpers/mock_responses.dart';

void main() {
  group('GiphyClient', () {
    late TestDioSetup setup;
    late GiphyClient client;

    setUp(() {
      setup = createTestDio();
      client = GiphyClient(apiKey: 'test-key', dio: setup.dio);
    });

    group('trending', () {
      test('returns ApiSuccess with parsed gifs and pagination', () async {
        final body = loadJson('gif_list_response.json');
        stubGifList(setup.adapter, path: GiphyEndpoints.trending, body: body);

        final result = await client.trending();

        expect(result, isA<ApiSuccess<PaginatedResponse<Gif>>>());
        final success = result as ApiSuccess<PaginatedResponse<Gif>>;
        expect(success.data.data, hasLength(1));
        expect(success.data.data.first.id, 'abc123');
        expect(success.data.pagination.totalCount, 100);
        expect(success.data.meta.msg, 'OK');
        expect(success.data.hasMore, isTrue);
      });

      test('passes pagination and rating query params without null keys', () async {
        final body = loadJson('gif_list_response.json');
        stubGifList(setup.adapter, path: GiphyEndpoints.trending, body: body);

        await client.trending(
          pagination: const PaginationParams(limit: 10, offset: 5),
          rating: 'g',
        );

        final params = lastGetQueryParams(
          setup.capturedRequests,
          GiphyEndpoints.trending,
        );
        expect(params, isNotNull);
        expect(params!['limit'], 10);
        expect(params['offset'], 5);
        expect(params['rating'], 'g');
        expect(params.containsKey('random_id'), isFalse);
        expect(params.containsKey('bundle'), isFalse);
      });

      test('returns ApiFailure on HTTP error', () async {
        stubDioError(
          setup.adapter,
          path: GiphyEndpoints.trending,
          statusCode: 401,
        );

        final result = await client.trending();

        expect(result, isA<ApiFailure<PaginatedResponse<Gif>>>());
        final failure = result as ApiFailure<PaginatedResponse<Gif>>;
        expect(failure.error.statusCode, 401);
      });

      test('returns ApiFailure on malformed data', () async {
        stubMalformedList(setup.adapter, path: GiphyEndpoints.trending);

        final result = await client.trending();

        expect(result, isA<ApiFailure<PaginatedResponse<Gif>>>());
      });
    });

    group('search', () {
      test('returns ApiSuccess with gifs', () async {
        final body = loadJson('gif_list_response.json');
        stubGifList(setup.adapter, path: GiphyEndpoints.search, body: body);

        final result = await client.search(query: 'cat');

        expect(result, isA<ApiSuccess<PaginatedResponse<Gif>>>());
        final success = result as ApiSuccess<PaginatedResponse<Gif>>;
        expect(success.data.data.first.title, 'Test GIF');
      });

      test('includes q in query parameters', () async {
        final body = loadJson('gif_list_response.json');
        stubGifList(setup.adapter, path: GiphyEndpoints.search, body: body);

        await client.search(query: 'cat');

        final params = lastGetQueryParams(
          setup.capturedRequests,
          GiphyEndpoints.search,
        );
        expect(params?['q'], 'cat');
      });

      test('returns ApiFailure on HTTP error', () async {
        stubDioError(
          setup.adapter,
          path: GiphyEndpoints.search,
          statusCode: 500,
        );

        final result = await client.search(query: 'cat');

        expect(result, isA<ApiFailure<PaginatedResponse<Gif>>>());
        final failure = result as ApiFailure<PaginatedResponse<Gif>>;
        expect(failure.error.statusCode, 500);
      });
    });

    group('getGifById', () {
      test('returns ApiSuccess with parsed gif', () async {
        final body = loadJson('single_gif_response.json');
        stubSingleGif(
          setup.adapter,
          path: GiphyEndpoints.singleGif('abc123'),
          body: body,
        );

        final result = await client.getGifById('abc123');

        expect(result, isA<ApiSuccess<Gif>>());
        final success = result as ApiSuccess<Gif>;
        expect(success.data.id, 'abc123');
        expect(success.data.title, 'Test GIF');
      });

      test('returns ApiFailure on 404', () async {
        stubDioError(
          setup.adapter,
          path: GiphyEndpoints.singleGif('missing'),
          statusCode: 404,
        );

        final result = await client.getGifById('missing');

        expect(result, isA<ApiFailure<Gif>>());
        final failure = result as ApiFailure<Gif>;
        expect(failure.error.statusCode, 404);
      });

      test('returns ApiFailure when data key is missing', () async {
        stubMissingData(
          setup.adapter,
          path: GiphyEndpoints.singleGif('abc123'),
        );

        final result = await client.getGifById('abc123');

        expect(result, isA<ApiFailure<Gif>>());
      });
    });

    group('getGifsByIds', () {
      test('returns ApiSuccess with gifs', () async {
        final body = loadJson('gif_list_response.json');
        stubGifList(setup.adapter, path: GiphyEndpoints.gifById, body: body);

        final result = await client.getGifsByIds(['a', 'b']);

        expect(result, isA<ApiSuccess<PaginatedResponse<Gif>>>());
        final success = result as ApiSuccess<PaginatedResponse<Gif>>;
        expect(success.data.data, hasLength(1));
      });

      test('joins ids in query parameters', () async {
        final body = loadJson('gif_list_response.json');
        stubGifList(setup.adapter, path: GiphyEndpoints.gifById, body: body);

        await client.getGifsByIds(['id1', 'id2']);

        final params = lastGetQueryParams(
          setup.capturedRequests,
          GiphyEndpoints.gifById,
        );
        expect(params?['ids'], 'id1,id2');
      });
    });

    group('constructor', () {
      test('default client uses Giphy base URL and api_key', () async {
        final defaultClient = GiphyClient(apiKey: 'my-api-key');
        final defaultSetup = createTestDio(apiKey: 'my-api-key');
        final defaultClientWithAdapter = GiphyClient(
          apiKey: 'my-api-key',
          dio: defaultSetup.dio,
        );

        final body = loadJson('gif_list_response.json');
        stubGifList(
          defaultSetup.adapter,
          path: GiphyEndpoints.trending,
          body: body,
        );

        final result = await defaultClientWithAdapter.trending();

        expect(result, isA<ApiSuccess<PaginatedResponse<Gif>>>());
        expect(defaultSetup.dio.options.baseUrl, GiphyEndpoints.baseUrl);
        expect(
          defaultSetup.dio.options.queryParameters?['api_key'],
          'my-api-key',
        );
        expect(defaultClient, isA<GiphyClient>());
      });
    });
  });
}
