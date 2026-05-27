import 'package:flutter/material.dart';
import 'package:giphy_client/giphy_client.dart';

class GifTile extends StatelessWidget {
  final Gif gif;

  const GifTile({super.key, required this.gif});

  @override
  Widget build(BuildContext context) {
    final imageUrl = gif.images?.fixedWidth?.url ?? gif.images?.original?.url;

    if (imageUrl == null) {
      return const SizedBox.shrink();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(imageUrl, fit: BoxFit.cover),
    );
  }
}
