import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:giphy_client/giphy_client.dart';

import '../../../../app/layout/orientation_layout.dart';

class GifPreview extends StatelessWidget {
  final Gif gif;

  const GifPreview({super.key, required this.gif});

  String? get _imageUrl {
    final images = gif.images;
    return images?.original?.url ??
        images?.fixedWidth?.url ??
        images?.downsized?.url;
  }

  double? _maxHeight(BuildContext context) {
    if (!isLandscape(context)) return null;

    final screenHeight = MediaQuery.sizeOf(context).height;
    return math.min(screenHeight * 0.55, 400);
  }

  Widget _placeholder() {
    return const Center(child: Icon(Icons.broken_image_outlined, size: 48));
  }

  Widget _buildConstrainedChild(BuildContext context, Widget child) {
    final maxHeight = _maxHeight(context);

    if (maxHeight == null) return child;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = _imageUrl;
    final maxHeight = _maxHeight(context);

    if (imageUrl == null) {
      return _buildConstrainedChild(
        context,
        AspectRatio(aspectRatio: 16 / 9, child: _placeholder()),
      );
    }

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        imageUrl,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;

          final progress = loadingProgress.expectedTotalBytes != null
              ? loadingProgress.cumulativeBytesLoaded /
                    loadingProgress.expectedTotalBytes!
              : null;

          return _buildConstrainedChild(
            context,
            SizedBox(
              height: maxHeight,
              child: Center(child: CircularProgressIndicator(value: progress)),
            ),
          );
        },
        errorBuilder: (_, _, _) => _buildConstrainedChild(
          context,
          AspectRatio(aspectRatio: 16 / 9, child: _placeholder()),
        ),
      ),
    );

    return _buildConstrainedChild(context, image);
  }
}
