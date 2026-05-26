import 'package:get_it/get_it.dart';
import '../navigation/navigation_cubit.dart';

final getIt = GetIt.instance;

void setupInjector() {
  getIt.registerLazySingleton(() => NavigationCubit());
}
