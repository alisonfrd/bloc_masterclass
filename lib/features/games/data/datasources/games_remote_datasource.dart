import 'package:bloc_masterclass/features/games/data/models/game_dto.dart';

abstract class GamesRemoteDatasource {
  Future<List<GameDto>> getPopularGames({int page = 1});
}
