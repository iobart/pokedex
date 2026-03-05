import '../../data/models/pokemon_model.dart';
import '../../data/models/pokemon_detail_model.dart';

abstract class PokemonRepository {
  Future<List<PokemonModel>> fetchPokemons({int offset = 0, int limit = 20});
  
  Stream<List<PokemonModel>> fetchPokemonsProgressive({int offset = 0, int limit = 20, int batchSize = 5});
  
  Future<PokemonDetailModel> fetchPokemonDetail(String nameOrId);
}

