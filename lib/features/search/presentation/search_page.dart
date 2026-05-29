import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/app/di/injector.dart';
import 'package:test/features/gif_grid/gif_grid.dart';
import 'package:test/features/search/presentation/bloc/search_event.dart';
import 'package:test/features/search/presentation/bloc/search_state.dart';
import '../presentation/bloc/search_bloc.dart';
import '../widgets/search_input.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final ScrollController _controller = ScrollController();
  late final SearchBloc _bloc;

  @override
  void initState() {
    super.initState();

    _bloc = getIt<SearchBloc>();

    _controller.addListener(() {
      _bloc.add(
        SearchScrollChanged(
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
      child: SafeArea(
        child: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            return CustomScrollView(
              controller: _controller,
              slivers: [
                SliverToBoxAdapter(child: const SearchInput()),

                switch (state) {
                  SearchLoaded(:final gifs) => GifGrid(gifs: gifs),

                  SearchTyping() => const SliverFillRemaining(
                    child: Center(child: Text("Typing")),
                  ),

                  SearchLoading() => const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  ),

                  _ => const SliverFillRemaining(child: SizedBox.shrink()),
                },
              ],
            );
          },
        ),
      ),
    );
  }
}
