import '../../domain/entities/game.dart';

class GameDto {
  final int id;
  final String name;
  final String? backgroundImage;
  final double? rating;

  GameDto({
    required this.id,
    required this.name,
    required this.backgroundImage,
    required this.rating,
  });

  factory GameDto.fromJson(Map<String, dynamic> json) {
    return GameDto(
      id: json['id'] as int,
      name: json['name'] as String,
      backgroundImage: json['background_image'] as String?,
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Game toEntity() => Game(
    id: id,
    name: name,
    backgroundImage: backgroundImage,
    rating: rating,
  );
}
