import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'navigation/app_routes.dart';
import 'tabs/bloc/tab_bloc.dart';
import 'tabs/presentation/home_page.dart';
import 'di/injector.dart';
import 'navigation/app_coordinator.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final coordinator = getIt<AppCoordinator>();

    return MultiBlocProvider(
      providers: [BlocProvider<TabBloc>(create: (_) => getIt<TabBloc>())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: coordinator.navigatorKey,
        initialRoute: AppRoutes.firstTab,

        routes: {
          AppRoutes.firstTab: (_) => const HomePage(),
          AppRoutes.secondTab: (_) => const HomePage(),
        },
      ),
    );
  }
}
