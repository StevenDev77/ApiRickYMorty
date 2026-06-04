import '../entities/character.dart';
import '../../data/repositories/character_repository_impl.dart';

class GetCharactersUseCase {
  final CharacterRepositoryImpl repository;
  GetCharactersUseCase(this.repository);

  Future<List<Character>> call() {
    return repository.getCharacters();
  }
}
