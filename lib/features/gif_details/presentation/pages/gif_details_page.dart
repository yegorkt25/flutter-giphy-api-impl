import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:giphy_client/giphy_client.dart';

import '../../../../app/layout/orientation_layout.dart';
import '../../../../app/network/widgets/network_error_view.dart';
import '../bloc/gif_details_bloc.dart';
import '../bloc/gif_details_event.dart';
import '../bloc/gif_details_state.dart';
import '../widgets/gif_metadata_section.dart';
import '../widgets/gif_preview.dart';

class GifDetailsPage extends StatelessWidget {
  final String gifId;

  const GifDetailsPage({super.key, required this.gifId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      restorationId: 'gif_details_$gifId',
      appBar: AppBar(title: const Text('GIF Details')),
      body: BlocBuilder<GifDetailsBloc, GifDetailsState>(
        builder: (context, state) {
          return switch (state) {
            GifDetailsInitial() || GifDetailsLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            GifDetailsError(:final error) => NetworkErrorView(
              error: error,
              onRetry: () =>
                  context.read<GifDetailsBloc>().add(const RefreshGifDetails()),
            ),
            GifDetailsLoaded(:final gif) => _GifDetailsContent(gif: gif),
          };
        },
      ),
    );
  }
}

class _GifDetailsContent extends StatelessWidget {
  final Gif gif;

  const _GifDetailsContent({required this.gif});

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.all(16);

    if (isLandscape(context)) {
      return SingleChildScrollView(
        padding: padding,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: GifPreview(gif: gif)),
            const SizedBox(width: 16),
            Expanded(child: _DetailsSections(gif: gif)),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GifPreview(gif: gif),
          const SizedBox(height: 24),
          _DetailsSections(gif: gif),
        ],
      ),
    );
  }
}

class _DetailsSections extends StatelessWidget {
  final Gif gif;

  const _DetailsSections({required this.gif});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [GifMetadataSection(gif: gif)],
    );
  }
}
