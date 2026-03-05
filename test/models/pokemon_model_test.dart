import 'package:flutter_test/flutter_test.dart';
import 'package:pokedex66/data/models/pokemon_model.dart';

void main() {
  test('PokemonModel JSON roundtrip', () {
    final json = {
      'id': 1,
      'name': 'bulbasaur',
      'imageUrl': 'https://example.com/bulbasaur.png',
      'types': ['grass', 'poison']
    };

    final model = PokemonModel.fromJson(json);
    expect(model.id, 1);
    expect(model.name, 'bulbasaur');
    expect(model.imageUrl, 'https://example.com/bulbasaur.png');
    expect(model.types, ['grass', 'poison']);

    final toJson = model.toJson();
    expect(toJson['id'], 1);
    expect(toJson['name'], 'bulbasaur');
  });
}

