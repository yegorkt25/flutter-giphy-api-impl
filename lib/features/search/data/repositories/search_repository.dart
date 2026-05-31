import 'package:giphy_client/giphy_client.dart';

import '../../../../app/network/network_connectivity_service.dart';
import '../../../../app/network/network_guard.dart';

class SearchRepository {
  final GiphyClient client;
  final NetworkConnectivityService network;

  SearchRepository({required this.client, required this.network});

  Future<ApiResult<List<Gif>>> getGifsByQuery({
    int limit = 25,
    int offset = 0,
    required String query,
  }) async {
    final offline = await offlineFailureOrNull<List<Gif>>(network);
    if (offline != null) return offline;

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

  Future<ApiResult<List<Gif>>> getTrendingGifs({
    int limit = 25,
    int offset = 0,
  }) async {
    final offline = await offlineFailureOrNull<List<Gif>>(network);
    if (offline != null) return offline;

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
