import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:giphy_client/giphy_client.dart';
import 'gif_tile.dart';

class GifGrid extends StatelessWidget {
  final List<Gif> gifs;
  final ScrollController? controller;

  const GifGrid({super.key, required this.gifs, this.controller});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final crossAxisCount = switch (width) {
      < 600 => 2,
      < 900 => 3,
      _ => 4,
    };

    return MasonryGridView.builder(
      controller: controller,
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
      ),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      itemCount: gifs.length,
      itemBuilder: (context, index) {
        return GifTile(gif: gifs[index]);
      },
    );
  }
}
