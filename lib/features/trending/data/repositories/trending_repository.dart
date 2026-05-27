import 'package:giphy_client/giphy_client.dart';

class TrendingRepository {
  final GiphyClient client;

  TrendingRepository({required this.client});

  Future<ApiResult<List<Gif>>> getTrandingGifs() async {
    final result = await client.trending(
      pagination: const PaginationParams(limit: 25, offset: 0),
    );

    switch (result) {
      case ApiSuccess(:final data):
        return ApiSuccess(data.data);
      case ApiFailure(:final error):
        return ApiFailure(error);
    }
  }
}
