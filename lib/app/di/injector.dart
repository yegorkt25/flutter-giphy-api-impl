import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:giphy_client/giphy_client.dart';
import 'package:test/features/trending/presentation/bloc/trending_bloc.dart';
import '../../features/trending/data/repositories/trending_repository.dart';
import '../navigation/navigation_cubit.dart';

final getIt = GetIt.instance;

void setupInjector() {
  final apiKey = dotenv.env['GIPHY_API_KEY'];

  if (apiKey == null || apiKey.isEmpty) {
    throw Exception("GIPHY_API_KEY is missing from .env");
  }

  getIt.registerLazySingleton<GiphyClient>(() => GiphyClient(apiKey: apiKey));

  getIt.registerLazySingleton<TrendingRepository>(
    () => TrendingRepository(client: getIt<GiphyClient>()),
  );

  getIt.registerFactory<TrendingBloc>(
    () => TrendingBloc(repository: getIt<TrendingRepository>()),
  );

  getIt.registerLazySingleton(() => NavigationCubit());
}
