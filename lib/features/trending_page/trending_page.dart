import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../trending/presentation/bloc/trending_state.dart';
import '../trending/presentation/bloc/trending_event.dart';
import '../trending/presentation/bloc/trending_bloc.dart';
import '../../app/di/injector.dart';

class TrendingPage extends StatelessWidget {
  const TrendingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TrendingBloc>()..add(const FetchTrendingGifs()),
      child: const TrendingView(),
    );
  }
}

class TrendingView extends StatelessWidget {
  const TrendingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TrendingBloc, TrendingState>(
        builder: ((context, state) {
          switch (state) {
            case TrendingInitial():
              return const SizedBox.shrink();
            case TrendingLoading():
              return const Center(child: CircularProgressIndicator());
            case TrendingLoaded(:final gifs):
              return ListView.builder(
                itemCount: gifs.length,
                itemBuilder: (context, index) {
                  final gif = gifs[index];

                  final imageUrl =
                      gif.images?.fixedHeight?.url ?? gif.images?.original?.url;

                  if (imageUrl == null) {
                    return Card(child: Text("The GIF failed loading"));
                  }

                  return Image.network(imageUrl);
                },
              );
            case TrendingError(:final message):
              return Center(child: Text(message));
          }
        }),
      ),
    );
  }
}
