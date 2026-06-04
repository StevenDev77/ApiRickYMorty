import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/character_model.dart';

class RickAndMortyDataSource {
  final String baseUrl = "https://rickandmortyapi.com/api/character";

  Future<List<CharacterModel>> fetchCharacters() async {
    final url = Uri.parse(baseUrl);
    final resp = await http.get(url);

    //validaciones
    if (resp.statusCode != 200) {
      throw Exception("Error al obtener los personajes");
    }
    //jsonDecode
    //jsonEncode
    final data = jsonDecode(resp.body);
    final List results = data["results"];
    return results.map((e) => CharacterModel.fromJson(e)).toList();
  }
}
