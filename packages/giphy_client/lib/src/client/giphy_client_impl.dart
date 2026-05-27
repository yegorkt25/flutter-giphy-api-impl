import 'package:dio/dio.dart';

import '../core/api_error.dart';
import '../core/api_result.dart';
import '../core/paginated_response.dart';
import '../core/pagination_params.dart';

import '../models/category/category.dart';
import '../models/common/meta.dart';
import '../models/common/pagination.dart';
import '../models/gif/gif.dart';
import '../models/term/term.dart';

import 'endpoints.dart';

class GiphyClient {
  final Dio _dio;

  GiphyClient({required String apiKey, Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: GiphyEndpoints.baseUrl,
              queryParameters: {'api_key': apiKey},
            ),
          );

  Future<ApiResult<PaginatedResponse<Gif>>> trending({
    PaginationParams pagination = const PaginationParams(),
    String? rating,
    String? randomId,
    String? bundle,
    String? countryCode,
    String? region,
    bool? removeLowContrast,
  }) async {
    return _getGifList(
      path: GiphyEndpoints.trending,
      queryParameters: {
        ...pagination.toQuery(),
        'rating': rating,
        'random_id': randomId,
        'bundle': bundle,
        'country_code': countryCode,
        'region': region,
        'remove_low_contrast': removeLowContrast,
      },
    );
  }

  Future<ApiResult<PaginatedResponse<Gif>>> search({
    required String query,
    PaginationParams pagination = const PaginationParams(),
    String? rating,
    String? lang,
    String? randomId,
    String? bundle,
    String? countryCode,
    String? region,
    bool? removeLowContrast,
  }) async {
    return _getGifList(
      path: GiphyEndpoints.search,
      queryParameters: {
        'q': query,
        ...pagination.toQuery(),
        'rating': rating,
        'lang': lang,
        'random_id': randomId,
        'bundle': bundle,
        'country_code': countryCode,
        'region': region,
        'remove_low_contrast': removeLowContrast,
      },
    );
  }

  Future<ApiResult<Gif>> getGifById(
    String gifId, {
    String? rating,
    String? randomId,
    String? countryCode,
    String? region,
  }) async {
    try {
      final response = await _dio.get(
        GiphyEndpoints.singleGif(gifId),
        queryParameters: {
          'rating': rating,
          'random_id': randomId,
          'country_code': countryCode,
          'region': region,
        },
      );

      final gif = Gif.fromJson(response.data['data']);

      return ApiSuccess(gif);
    } on DioException catch (e) {
      return ApiFailure(
        ApiError(
          message: e.message ?? 'Unknown error occurred',
          statusCode: e.response?.statusCode,
          error: e,
        ),
      );
    } catch (e) {
      return ApiFailure(ApiError(message: e.toString(), error: e));
    }
  }

  Future<ApiResult<PaginatedResponse<Gif>>> getGifsByIds(
    List<String> ids, {
    String? rating,
    String? randomId,
    String? countryCode,
    String? region,
  }) async {
    return _getGifList(
      path: GiphyEndpoints.gifById,
      queryParameters: {
        'ids': ids.join(','),
        'rating': rating,
        'random_id': randomId,
        'country_code': countryCode,
        'region': region,
      },
    );
  }

  Future<ApiResult<PaginatedResponse<Category>>> categories() async {
    try {
      final response = await _dio.get(GiphyEndpoints.categories);

      final data = (response.data['data'] as List<dynamic>)
          .map((e) => Category.fromJson(e))
          .toList();

      final pagination = Pagination.fromJson(response.data['pagination']);
      final meta = Meta.fromJson(response.data['meta']);

      return ApiSuccess(
        PaginatedResponse<Category>(
          data: data,
          pagination: pagination,
          meta: meta,
        ),
      );
    } on DioException catch (e) {
      return ApiFailure(
        ApiError(
          message: e.message ?? 'Unknown error occurred',
          statusCode: e.response?.statusCode,
          error: e,
        ),
      );
    } catch (e) {
      return ApiFailure(ApiError(message: e.toString(), error: e));
    }
  }

  Future<ApiResult<List<Term>>> autocomplete({
    required String query,
    int limit = 5,
    int offset = 0,
  }) async {
    return _getTermList(
      path: GiphyEndpoints.autocomplete,
      queryParameters: {'q': query, 'limit': limit, 'offset': offset},
    );
  }

  Future<ApiResult<List<Term>>> relatedTags(String term) async {
    return _getTermList(path: GiphyEndpoints.relatedTags(term));
  }

  Future<ApiResult<List<String>>> trendingSearches() async {
    try {
      final response = await _dio.get(GiphyEndpoints.trendingSearches);

      final data = (response.data['data'] as List<dynamic>)
          .map((e) => e.toString())
          .toList();

      return ApiSuccess(data);
    } on DioException catch (e) {
      return ApiFailure(
        ApiError(
          message: e.message ?? 'Unknown error occurred',
          statusCode: e.response?.statusCode,
          error: e,
        ),
      );
    } catch (e) {
      return ApiFailure(ApiError(message: e.toString(), error: e));
    }
  }

  Future<ApiResult<PaginatedResponse<Gif>>> _getGifList({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: _removeNulls(queryParameters),
      );

      final data = (response.data['data'] as List<dynamic>)
          .map((e) => Gif.fromJson(e))
          .toList();

      final pagination = Pagination.fromJson(response.data['pagination']);
      final meta = Meta.fromJson(response.data['meta']);

      return ApiSuccess(
        PaginatedResponse<Gif>(data: data, pagination: pagination, meta: meta),
      );
    } on DioException catch (e) {
      return ApiFailure(
        ApiError(
          message: e.message ?? 'Unknown error occurred',
          statusCode: e.response?.statusCode,
          error: e,
        ),
      );
    } catch (e) {
      return ApiFailure(ApiError(message: e.toString(), error: e));
    }
  }

  Future<ApiResult<List<Term>>> _getTermList({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: _removeNulls(queryParameters),
      );

      final data = (response.data['data'] as List<dynamic>)
          .map((e) => Term.fromJson(e))
          .toList();

      return ApiSuccess(data);
    } on DioException catch (e) {
      return ApiFailure(
        ApiError(
          message: e.message ?? 'Unknown error occurred',
          statusCode: e.response?.statusCode,
          error: e,
        ),
      );
    } catch (e) {
      return ApiFailure(ApiError(message: e.toString(), error: e));
    }
  }

  Map<String, dynamic>? _removeNulls(Map<String, dynamic>? map) {
    if (map == null) {
      return null;
    }

    final result = <String, dynamic>{};

    for (final entry in map.entries) {
      if (entry.value != null) {
        result[entry.key] = entry.value;
      }
    }

    return result;
  }
}
