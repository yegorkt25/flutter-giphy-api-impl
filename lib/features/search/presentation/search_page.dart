import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app/di/injector.dart';
import '../../../app/network/widgets/network_error_view.dart';
import '../../gif_details/presentation/gif_details_navigation.dart';
import '../../gif_grid/gif_grid.dart';
import '../presentation/bloc/search_event.dart';
import '../presentation/bloc/search_state.dart';
import '../presentation/bloc/search_bloc.dart';
import '../../search_placeholder/presentation/widgets/search_placeholder.dart';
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
      child: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          return CustomScrollView(
            key: const PageStorageKey<String>('search_scroll'),
            controller: _controller,
            slivers: [
              SliverToBoxAdapter(child: const SearchInput()),

              switch (state) {
                SearchInitial() => const SliverFillRemaining(
                  child: SearchPlaceholder(),
                ),

                SearchEmpty(:final query) when query.isEmpty =>
                  const SliverFillRemaining(child: SearchPlaceholder()),

                SearchEmpty() => SliverFillRemaining(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        'No results found',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),

                SearchTyping() || SearchLoading() => const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),

                SearchLoaded(:final gifs) => GifGrid(
                  gifs: gifs,
                  onGifTap: (id) => GifDetailsNavigation.open(context, id),
                ),

                SearchError(:final error, :final query) => SliverFillRemaining(
                  child: NetworkErrorView(
                    error: error,
                    onRetry: () => _bloc.add(FetchSearchResults(query)),
                  ),
                ),
              },
            ],
          );
        },
      ),
    );
  }
}
