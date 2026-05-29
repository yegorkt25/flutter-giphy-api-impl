import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/trending/presentation/trending_page.dart';
import '../../../features/search/presentation/search_page.dart';
import '../../navigation/navigation_cubit.dart';
import '../../navigation/navigation_state.dart';
import '../../navigation/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;

    final bloc = context.read<NavigationCubit>();

    final route = routeFromIndex(_tabController.index);

    bloc.goTo(route);
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NavigationCubit, NavigationState>(
      listenWhen: (prev, curr) => prev.route != curr.route,
      listener: (context, state) {
        final index = indexFromRoute(state.route);

        if (_tabController.index != index) {
          _tabController.animateTo(index);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              TabBarView(
                controller: _tabController,
                children: [TrendingPage(), SearchPage()],
              ),

              // TOP OVERLAY
              Column(
                children: [
                  Container(
                    // color: Colors.red,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,

                        colors: [
                          Color.fromARGB(255, 100, 100, 100),
                          Color.fromARGB(0, 37, 37, 37),
                        ],
                      ),
                    ),

                    child: TabBar(
                      controller: _tabController,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white,
                      dividerColor: Colors.transparent,

                      tabs: const [
                        Tab(text: 'Trending'),
                        Tab(text: 'Search'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
