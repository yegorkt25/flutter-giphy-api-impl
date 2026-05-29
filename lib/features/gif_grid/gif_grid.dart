import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:giphy_client/giphy_client.dart';
import 'gif_tile.dart';

class GifGrid extends StatelessWidget {
  final List<Gif> gifs;
  final double top, bottom, left, right;
  const GifGrid({
    super.key,
    required this.gifs,
    this.bottom = 0,
    this.left = 16,
    this.right = 16,
    this.top = 0,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final crossAxisCount = switch (width) {
      < 600 => 2,
      < 900 => 3,
      _ => 4,
    };

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        left, // left
        top, // top
        right, // right
        bottom, // bottom
      ),
      sliver: SliverMasonryGrid.count(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childCount: gifs.length,
        itemBuilder: (context, index) {
          return GifTile(gif: gifs[index]);
        },
      ),
    );
  }
}
