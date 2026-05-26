import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'navigation/app_router.dart';
import 'navigation/navigation_cubit.dart';
import 'di/injector.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => getIt<NavigationCubit>())],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: AppRouter()),
    );
  }
}
