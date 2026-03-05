import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:pokedex66/domain/repositories/pokemon_repository.dart';
import 'package:pokedex66/data/models/pokemon_model.dart';
import 'package:pokedex66/presentation/providers/pokemon_provider.dart';

class _MockRepo extends Mock implements PokemonRepository {}

void main() {
  test('pokemonListProvider returns data and can be overridden', () async {
    final mock = _MockRepo();
    when(() => mock.fetchPokemons(offset: any(named: 'offset'), limit: any(named: 'limit'))).thenAnswer((inv) async {
      final offset = inv.namedArguments[#offset] as int? ?? 0;
      final limit = inv.namedArguments[#limit] as int? ?? 20;
      return List.generate(limit, (i) => PokemonModel(id: offset + i + 1, name: 'p${offset + i + 1}'));
    });

    final container = ProviderContainer(overrides: [pokemonRepositoryProvider.overrideWith((ref) => mock)]);
    addTearDown(container.dispose);

    // read provider family for offset 0, limit 5
    final provider = pokemonListProvider(offset: 0, limit: 5);
    final result = await container.read(provider.future);
    expect(result.length, 5);

    // read next page
    final provider2 = pokemonListProvider(offset: 5, limit: 5);
    final result2 = await container.read(provider2.future);
    expect(result2.length, 5);
  });
}
