import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../gif_grid/gif_grid.dart';
import 'bloc/trending_state.dart';
import 'bloc/trending_event.dart';
import 'bloc/trending_bloc.dart';
import '../../../app/di/injector.dart';

class TrendingPage extends StatefulWidget {
  const TrendingPage({super.key});

  @override
  State<TrendingPage> createState() => _TrendingPageState();
}

class _TrendingPageState extends State<TrendingPage> {
  final ScrollController _controller = ScrollController();

  late final TrendingBloc _bloc;

  @override
  void initState() {
    super.initState();

    _bloc = getIt<TrendingBloc>();
    _bloc.add(const FetchInitialTrendingGifs());

    _controller.addListener(() {
      final currentPixels = _controller.position.pixels;
      final maxScrollExtent = _controller.position.maxScrollExtent;

      _bloc.add(
        TrendingScrollChanged(
          pixels: currentPixels,
          maxScrollExtent: maxScrollExtent,
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        body: BlocBuilder<TrendingBloc, TrendingState>(
          builder: (context, state) {
            switch (state) {
              case TrendingInitial():
                return const SizedBox.shrink();
              case TrendingLoading():
                return const Center(child: CircularProgressIndicator());
              case TrendingLoaded(:final gifs):
                return GifGrid(gifs: gifs, controller: _controller);
              case TrendingError(:final message):
                return Center(child: Text(message));
            }
          },
        ),
      ),
    );
  }
}
