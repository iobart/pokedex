import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/datasources/pokedex_api.dart';
import '../../data/repositories/pokemon_repository_impl.dart';
import '../../data/models/pokemon_model.dart';
import '../../data/models/pokemon_detail_model.dart';
import '../../domain/repositories/pokemon_repository.dart';

part 'pokemon_provider.g.dart';

/// Provider for the repository so tests can override it.
@riverpod
PokemonRepository pokemonRepository( ref) {
  final api = PokedexApi();
  return PokemonRepositoryImpl(api);
}

@riverpod
Future<List<PokemonModel>> pokemonList( ref, {int offset = 0, int limit = 20}) async {
  final repo = ref.read(pokemonRepositoryProvider);
  final list = await repo.fetchPokemons(offset: offset, limit: limit);
  return list;
}

/// Provider for fetching pokemon detail
@riverpod
Future<PokemonDetailModel> pokemonDetail( ref, String nameOrId) async {
  final repo = ref.read(pokemonRepositoryProvider);
  return repo.fetchPokemonDetail(nameOrId);
}

/// Provider for progressive loading of pokemon list (yields batches)
@riverpod
Stream<List<PokemonModel>> pokemonListProgressive( ref, {int offset = 0, int limit = 20, int batchSize = 5}) async* {
  final repo = ref.read(pokemonRepositoryProvider);
  yield* repo.fetchPokemonsProgressive(offset: offset, limit: limit, batchSize: batchSize);
}
