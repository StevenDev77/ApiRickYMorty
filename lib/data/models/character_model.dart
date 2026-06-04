import '../../domain/entities/character.dart';

class CharacterModel extends Character {
  CharacterModel({
    required super.id,
    required super.name,
    required super.image,
    required super.status,
    required super.species,
  });

  //json a objeto
  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json["id"] as int,
      name: json["name"] as String,
      image: json["image"] as String,
      status: json["status"] as String? ?? "unknown",
      species: json["species"] as String? ?? "unknown",
    );
  }
}
