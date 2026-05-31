import 'package:giphy_client/giphy_client.dart';

import 'network_connectivity_service.dart';
import 'offline_api_error.dart';

Future<ApiResult<T>?> offlineFailureOrNull<T>(
  NetworkConnectivityService network,
) async {
  if (!await network.isConnected) {
    return ApiFailure(offlineApiError());
  }
  return null;
}
