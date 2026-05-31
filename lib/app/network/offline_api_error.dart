import 'package:giphy_client/giphy_client.dart';

import 'app_failure_messages.dart';
import 'offline_exception.dart';

ApiError offlineApiError() => ApiError(
  message: AppFailureMessages.offline,
  error: const OfflineException(),
);

extension ApiErrorX on ApiError {
  bool get isOffline => error is OfflineException;
}
