sealed class NetworkStatus {
  const NetworkStatus();
}

final class NetworkOnline extends NetworkStatus {
  const NetworkOnline();
}

final class NetworkOffline extends NetworkStatus {
  const NetworkOffline();
}
