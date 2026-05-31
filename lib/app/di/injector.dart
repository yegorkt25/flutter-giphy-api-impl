import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:giphy_client/giphy_client.dart';
import '../network/connectivity_plus_service.dart';
import '../network/network_connectivity_service.dart';
import '../network/network_cubit.dart';
import '../../../features/gif_details/data/repositories/gif_details_repository.dart';
import '../../../features/gif_details/presentation/bloc/gif_details_bloc.dart';
import '../../../features/search/data/repositories/search_repository.dart';
import '../../../features/search/presentation/bloc/search_bloc.dart';
import '../../features/trending/presentation/bloc/trending_bloc.dart';
import '../../features/trending/data/repositories/trending_repository.dart';
import '../navigation/navigation_cubit.dart';

final getIt = GetIt.instance;

void setupInjector() {
  final apiKey = dotenv.env['GIPHY_API_KEY'];

  if (apiKey == null || apiKey.isEmpty) {
    throw Exception("GIPHY_API_KEY is missing from .env");
  }

  getIt.registerLazySingleton<NetworkConnectivityService>(
    () => ConnectivityPlusService(),
  );

  getIt.registerLazySingleton<NetworkCubit>(
    () => NetworkCubit(connectivity: getIt<NetworkConnectivityService>()),
  );

  getIt.registerLazySingleton<GiphyClient>(() => GiphyClient(apiKey: apiKey));

  getIt.registerLazySingleton<TrendingRepository>(
    () => TrendingRepository(
      client: getIt<GiphyClient>(),
      network: getIt<NetworkConnectivityService>(),
    ),
  );

  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepository(
      client: getIt<GiphyClient>(),
      network: getIt<NetworkConnectivityService>(),
    ),
  );

  getIt.registerLazySingleton<GifDetailsRepository>(
    () => GifDetailsRepository(
      client: getIt<GiphyClient>(),
      network: getIt<NetworkConnectivityService>(),
    ),
  );

  getIt.registerFactory<TrendingBloc>(
    () => TrendingBloc(
      repository: getIt<TrendingRepository>(),
      network: getIt<NetworkConnectivityService>(),
    ),
  );

  getIt.registerFactory<SearchBloc>(
    () => SearchBloc(
      repository: getIt<SearchRepository>(),
      network: getIt<NetworkConnectivityService>(),
    ),
  );

  getIt.registerFactory<GifDetailsBloc>(
    () => GifDetailsBloc(
      repository: getIt<GifDetailsRepository>(),
      network: getIt<NetworkConnectivityService>(),
    ),
  );

  getIt.registerLazySingleton(() => NavigationCubit());
}
