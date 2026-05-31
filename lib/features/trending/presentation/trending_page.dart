import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/network/widgets/network_error_view.dart';
import '../../gif_details/presentation/gif_details_navigation.dart';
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
      _bloc.add(
        TrendingScrollChanged(
          pixels: _controller.position.pixels,
          maxScrollExtent: _controller.position.maxScrollExtent,
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<TrendingBloc, TrendingState>(
            builder: (context, state) {
              return CustomScrollView(
                key: const PageStorageKey<String>('trending_scroll'),
                controller: _controller,
                slivers: [
                  switch (state) {
                    TrendingInitial() => const SliverFillRemaining(
                      child: SizedBox.shrink(),
                    ),

                    TrendingLoading() => const SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator()),
                    ),

                    TrendingLoaded(:final gifs) => GifGrid(
                      gifs: gifs,
                      top: 50,
                      onGifTap: (id) => GifDetailsNavigation.open(context, id),
                    ),

                    TrendingError(:final error) => SliverFillRemaining(
                      child: NetworkErrorView(
                        error: error,
                        onRetry: () =>
                            _bloc.add(const FetchInitialTrendingGifs()),
                      ),
                    ),
                  },
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
