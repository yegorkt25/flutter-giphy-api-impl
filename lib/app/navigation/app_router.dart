import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_routes.dart';
import 'navigation_cubit.dart';
import 'navigation_state.dart';
import '../tabs/presentation/home_page.dart';

class AppRouter extends StatelessWidget {
  const AppRouter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationCubit, NavigationState>(
      builder: (context, state) {
        switch (state.route) {
          case AppRoute.firstTab:
          case AppRoute.secondTab:
            return const HomePage();
        }
      },
    );
  }
}
