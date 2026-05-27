import 'package:giphy_client/giphy_client.dart';

class TrendingRepository {
  final GiphyClient client;

  TrendingRepository({required this.client});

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
