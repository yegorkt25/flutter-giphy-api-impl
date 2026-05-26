import 'package:get_it/get_it.dart';
import '../tabs/bloc/tab_bloc.dart';
import '../navigation/app_coordinator.dart';

final getIt = GetIt.instance;

void setupInjector() {
  getIt.registerLazySingleton<AppCoordinator>(() => AppCoordinator());
  getIt.registerFactory<TabBloc>(() => TabBloc(getIt<AppCoordinator>()));
}
