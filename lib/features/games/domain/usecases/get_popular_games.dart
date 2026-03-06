import 'package:bloc_masterclass/features/games/domain/entities/game.dart';
import 'package:bloc_masterclass/features/games/domain/repositories/games_repository.dart';

class GetPopularGames {
  final GamesRepository gamesRepository;

  GetPopularGames(this.gamesRepository);

  Future<List<Game>> call({int page = 1}) async {
    return gamesRepository.getPopularGames(page: page);
  }
}
