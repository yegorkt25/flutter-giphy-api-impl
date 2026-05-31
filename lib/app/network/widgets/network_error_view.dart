import 'package:flutter/material.dart';
import 'package:giphy_client/giphy_client.dart';

import '../offline_api_error.dart';

class NetworkErrorView extends StatelessWidget {
  final ApiError error;
  final VoidCallback onRetry;

  const NetworkErrorView({
    super.key,
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final icon = error.isOffline ? Icons.wifi_off : Icons.error_outline;
    final message = error.message.isNotEmpty
        ? error.message
        : 'Something went wrong. Please try again.';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
