import 'package:giphy_client/giphy_client.dart';

class SearchRepository {
  final GiphyClient client;

  SearchRepository({required this.client});

  Future<ApiResult<List<Gif>>> getGifsByQuery({
    int limit = 25,
    int offset = 0,
    required String query,
  }) async {
    final result = await client.search(
      query: query,
      pagination: PaginationParams(limit: limit, offset: offset),
    );

    switch (result) {
      case ApiSuccess(:final data):
        return ApiSuccess(data.data);
      case ApiFailure(:final error):
        return ApiFailure(error);
    }
  }

  Future<ApiResult<List<Gif>>> getTrandingGifs({
    int limit = 25,
    int offset = 0,
  }) async {
    final result = await client.trending(
      pagination: PaginationParams(limit: limit, offset: offset),
    );

    switch (result) {
      case ApiSuccess(:final data):
        return ApiSuccess(data.data);
      case ApiFailure(:final error):
        return ApiFailure(error);
    }
  }
}
