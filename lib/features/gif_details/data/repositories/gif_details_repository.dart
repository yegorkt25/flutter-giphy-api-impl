import 'package:giphy_client/giphy_client.dart';

import '../../../../app/network/network_connectivity_service.dart';
import '../../../../app/network/network_guard.dart';

class GifDetailsRepository {
  final GiphyClient client;
  final NetworkConnectivityService network;

  GifDetailsRepository({required this.client, required this.network});

  Future<ApiResult<Gif>> getGifById(String id) async {
    final offline = await offlineFailureOrNull<Gif>(network);
    if (offline != null) return offline;

    final result = await client.getGifById(id);

    switch (result) {
      case ApiSuccess(:final data):
        return ApiSuccess(data);
      case ApiFailure(:final error):
        return ApiFailure(error);
    }
  }
}
