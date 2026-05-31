import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../network_cubit.dart';
import '../network_state.dart';

class NetworkAvailabilityOverlay extends StatelessWidget {
  final Widget child;

  const NetworkAvailabilityOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkCubit, NetworkState>(
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);

        messenger.clearMaterialBanners();

        if (state is NetworkOfflineState) {
          messenger.showMaterialBanner(
            MaterialBanner(
              content: const Text("You're offline"),
              leading: const Icon(Icons.wifi_off),
              backgroundColor: Theme.of(context).colorScheme.errorContainer,
              actions: [
                TextButton(
                  onPressed: () => messenger.hideCurrentMaterialBanner(),
                  child: const Text('Dismiss'),
                ),
              ],
            ),
          );
        }
      },
      child: child,
    );
  }
}
