import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:pokedex66/data/repositories/pokemon_repository_impl.dart';
import 'package:pokedex66/data/datasources/pokedex_api.dart';

class FakePokedexApi extends PokedexApi {
  FakePokedexApi() : super(dio: Dio());

  @override
  Future<Response> fetchPokemonList({int offset = 0, int limit = 20}) async {
    final data = {
      'results': List.generate(limit, (i) => {'name': 'pokemon_${offset + i + 1}'})
    };
    return Response(requestOptions: RequestOptions(path: ''), statusCode: 200, data: data);
  }
}

void main() {
  test('PokemonRepositoryImpl returns list from fake api', () async {
    final api = FakePokedexApi();
    final repo = PokemonRepositoryImpl(api);

    final list = await repo.fetchPokemons(offset: 0, limit: 5);
    expect(list.length, 5);
    expect(list.first.name, 'pokemon_1');
  });
}

