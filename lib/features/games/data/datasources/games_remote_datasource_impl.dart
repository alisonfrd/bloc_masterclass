import 'package:bloc_masterclass/core/network/rawg_client.dart';
import 'package:bloc_masterclass/features/games/data/datasources/games_remote_datasource.dart';
import 'package:bloc_masterclass/features/games/data/models/game_dto.dart';

class GamesRemoteDatasourceImpl implements GamesRemoteDatasource {
  final RawgClient client;

  GamesRemoteDatasourceImpl(this.client);

  @override
  Future<List<GameDto>> getPopularGames({int page = 1}) async {
    final response = await client.get(
      '/games',
      queryParameters: {'page': page, 'page_size': 20, 'ordering': '-rating'},
    );

    final results = response.data['results'] as List<dynamic>;

    return results
        .map((item) => GameDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
