import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../trending/presentation/bloc/trending_state.dart';
import '../trending/presentation/bloc/trending_event.dart';
import '../trending/presentation/bloc/trending_bloc.dart';
import '../../app/di/injector.dart';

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

      print('\x1B[41m\x1B[37m $currentPixels $maxScrollExtent \x1B[0m');
      if (_controller.position.pixels >=
          _controller.position.maxScrollExtent - 300) {
        print('\x1B[41m\x1B[37m REACHED MAXSCROLL \x1B[0m');

        _bloc.add(const FetchMoreTrendingGifs());
      }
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
                return ListView.builder(
                  controller: _controller,
                  itemCount: gifs.length + (state.hasReachedEnd ? 0 : 1),
                  itemBuilder: (context, index) {
                    if (index >= state.gifs.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final gif = gifs[index];

                    final imageUrl =
                        gif.images?.fixedHeight?.url ??
                        gif.images?.original?.url;

                    if (imageUrl == null) {
                      return Card(child: Text("The GIF failed loading"));
                    }

                    return Image.network(imageUrl);
                  },
                );
              case TrendingError(:final message):
                return Center(child: Text(message));
            }
          },
        ),
      ),
    );
  }
}
