import '../../domain/entities/character.dart';
import '../datasource/rick_and_morty_datasource.dart';

class CharacterRepositoryImpl {
  final RickAndMortyDataSource dataSource;
  CharacterRepositoryImpl(this.dataSource);

  Future<List<Character>> getCharacters() async {
    return dataSource.fetchCharacters();
  }
}
