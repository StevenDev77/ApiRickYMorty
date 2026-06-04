import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/datasource/rick_and_morty_datasource.dart';
import 'data/repositories/character_repository_impl.dart';
import 'domain/usecases/get_characters_usecase.dart';
import 'presentation/viewmodel/character_viewmodel.dart';
import 'presentation/routes/app_routes.dart';

void main() {
  // Inyección de dependencias
  final datasource = RickAndMortyDataSource(); // Objeto que se conecta a la API
  final repository = CharacterRepositoryImpl(datasource); // Usa el datasource
  final usecase = GetCharactersUseCase(repository); // Representa la lógica de negocio

  runApp(MyApp(usecase: usecase));
}

class MyApp extends StatelessWidget {
  final GetCharactersUseCase usecase;
  const MyApp({super.key, required this.usecase});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterViewModel(usecase)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: AppRoutes.routes(),
        initialRoute: "/",
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
      ),
    );
  }
}

