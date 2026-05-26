import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test/app/navigation/navigation_cubit.dart';
import 'package:test/app/navigation/navigation_state.dart';
import '../../../features/first_tab/first_tab_page.dart';
import '../../../features/second_tab/second_tab_page.dart';
import '../../navigation/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        final currentIndex = indexFromRoute(state.route);

        return Scaffold(
          body: Stack(
            children: [
              _buildTab(
                visible: state.route == AppRoute.firstTab,
                child: FirstTabPage(),
              ),
              _buildTab(
                visible: state.route == AppRoute.secondTab,
                child: SecondTabPage(),
              ),
            ],
          ),

          bottomNavigationBar: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              final route = routeFromIndex(index);

              if (route == state.route) return;

              context.read<NavigationCubit>().goTo(route);
            },

            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'First'),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Second',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTab({required bool visible, required Widget child}) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        child: AnimatedSlide(
          duration: const Duration(milliseconds: 250),
          offset: visible ? Offset.zero : const Offset(0.05, 0),
          child: child,
        ),
      ),
    );
  }
}
