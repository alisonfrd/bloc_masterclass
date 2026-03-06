import 'package:bloc_masterclass/features/games/data/datasources/games_remote_datasource.dart';
import 'package:bloc_masterclass/features/games/data/models/game_dto.dart';

import '../entities/game.dart';
import 'games_repository.dart';

class GamesRepositoryImpl implements GamesRepository {
  final GamesRemoteDatasource remoteDatasource;

  GamesRepositoryImpl(this.remoteDatasource);

  @override
  Future<List<Game>> getPopularGames({int page = 1}) async {
    final result = await remoteDatasource.getPopularGames(page: page);

    return result.map((item) => item.toEntity()).toList();
  }
}
