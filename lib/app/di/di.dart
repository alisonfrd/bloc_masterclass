import 'package:bloc_masterclass/app/di/env.dart';
import 'package:bloc_masterclass/core/network/rawg_client.dart';
import 'package:bloc_masterclass/features/games/data/datasources/games_remote_datasource.dart';
import 'package:bloc_masterclass/features/games/data/datasources/games_remote_datasource_impl.dart';
import 'package:bloc_masterclass/features/games/domain/repositories/games_repository.dart';
import 'package:bloc_masterclass/features/games/domain/repositories/games_repository_impl.dart';
import 'package:get_it/get_it.dart';

import '../../features/games/domain/usecases/get_popular_games.dart';

final getIt = GetIt.instance;

Future<void> setupDI() async {
  Env.validate();

  getIt.registerLazySingleton<RawgClient>(() => RawgClient(Env.rawgApiKey));

  getIt.registerLazySingleton<GamesRemoteDatasource>(
    () => GamesRemoteDatasourceImpl(getIt<RawgClient>()),
  );

  getIt.registerLazySingleton<GamesRepository>(
    () => GamesRepositoryImpl(getIt<GamesRemoteDatasource>()),
  );

  getIt.registerLazySingleton<GetPopularGames>(
    () => GetPopularGames(getIt<GamesRepository>()),
  );
}
