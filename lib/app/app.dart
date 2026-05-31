import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'network/network_cubit.dart';
import 'network/widgets/network_availability_overlay.dart';
import 'navigation/app_router.dart';
import 'navigation/navigation_cubit.dart';
import 'di/injector.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<NavigationCubit>()),
        BlocProvider(create: (_) => getIt<NetworkCubit>()..start()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        restorationScopeId: 'app',
        builder: (context, child) {
          return NetworkAvailabilityOverlay(child: child!);
        },
        home: AppRouter(),
      ),
    );
  }
}
