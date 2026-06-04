import 'package:flutter/material.dart';
import '../../domain/entities/character.dart';
import '../../domain/usecases/get_characters_usecase.dart';

class CharacterViewModel extends ChangeNotifier {
  final GetCharactersUseCase getCharactersUseCase;
  List<Character> characters = [];
  bool loading = false;
  String? errorMessage;

  CharacterViewModel(this.getCharactersUseCase);

  Future<void> loadCharacters() async {
    loading = true;
    notifyListeners();

    try {
      characters = await getCharactersUseCase();
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Error al cargar los personajes: $e';
    }

    loading = false;
    notifyListeners();
  }
}
