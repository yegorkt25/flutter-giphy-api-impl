import 'package:flutter/material.dart';
import 'package:giphy_client/giphy_client.dart';

class GifTile extends StatelessWidget {
  final Gif gif;
  final VoidCallback? onTap;

  const GifTile({super.key, required this.gif, this.onTap});

  @override
  Widget build(BuildContext context) {
    final imageUrl = gif.images?.fixedWidth?.url ?? gif.images?.original?.url;

    if (imageUrl == null) {
      return const SizedBox.shrink();
    }

    final image = ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(imageUrl, fit: BoxFit.cover),
    );

    if (onTap == null) return image;

    return GestureDetector(
      onTap: onTap,
      child: image,
    );
  }
}
