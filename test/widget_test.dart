// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:pry_consumo_api/data/datasource/rick_and_morty_datasource.dart';
import 'package:pry_consumo_api/data/repositories/character_repository_impl.dart';
import 'package:pry_consumo_api/domain/usecases/get_characters_usecase.dart';
import 'package:pry_consumo_api/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    final datasource = RickAndMortyDataSource();
    final repository = CharacterRepositoryImpl(datasource);
    final usecase = GetCharactersUseCase(repository);

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(usecase: usecase));
  });
}
