import 'package:bloc_masterclass/features/games/domain/entities/game.dart';

abstract class GamesRepository {
  Future<List<Game>> getPopularGames({int page = 1});
}
