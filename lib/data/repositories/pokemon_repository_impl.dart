import 'package:dio/dio.dart';

import '../../data/datasources/pokedex_api.dart';
import '../models/pokemon_model.dart';
import '../models/pokemon_detail_model.dart';
import '../../domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokedexApi api;

  PokemonRepositoryImpl(this.api);

  @override
  Future<List<PokemonModel>> fetchPokemons({int offset = 0, int limit = 20}) async {
    final response = await api.fetchPokemonList(offset: offset, limit: limit);
    if (response.statusCode == 200) {
      final data = response.data as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;

      const batchSize = 5;
      final List<PokemonModel> list = [];

      for (var i = 0; i < results.length; i += batchSize) {
        final end = (i + batchSize < results.length) ? i + batchSize : results.length;
        final batch = results.sublist(i, end);

        final futures = batch.asMap().entries.map((entry) {
          final item = entry.value;
          final index = i + entry.key;
          final name = item['name'] as String;
          final id = offset + index + 1;
          return _fetchPokemonDetail(name, id);
        }).toList();

        final batchResults = await Future.wait(futures);
        list.addAll(batchResults);
      }

      return list;
    }
    throw DioException(requestOptions: response.requestOptions, response: response);
  }

  @override
  Stream<List<PokemonModel>> fetchPokemonsProgressive({int offset = 0, int limit = 20, int batchSize = 5}) async* {
    final response = await api.fetchPokemonList(offset: offset, limit: limit);
    if (response.statusCode == 200) {
      final data = response.data as Map<String, dynamic>;
      final results = data['results'] as List<dynamic>;

      final List<PokemonModel> accumulated = [];

      for (var i = 0; i < results.length; i += batchSize) {
        final end = (i + batchSize < results.length) ? i + batchSize : results.length;
        final batch = results.sublist(i, end);

        final futures = batch.asMap().entries.map((entry) {
          final item = entry.value;
          final index = i + entry.key;
          final name = item['name'] as String;
          final id = offset + index + 1;
          return _fetchPokemonDetail(name, id);
        }).toList();

        final batchResults = await Future.wait(futures);
        accumulated.addAll(batchResults);

        yield List<PokemonModel>.from(accumulated);
      }
    } else {
      throw DioException(requestOptions: response.requestOptions, response: response);
    }
  }

  Future<PokemonModel> _fetchPokemonDetail(String name, int id) async {
    try {
      final detailResponse = await api.fetchPokemonDetail(name);
      if (detailResponse.statusCode == 200) {
        final detail = detailResponse.data as Map<String, dynamic>;
        final typesData = detail['types'] as List<dynamic>;
        final typeNames = typesData
            .map((t) => (t['type'] as Map<String, dynamic>)['name'] as String)
            .toList();

        final imageUrl = detail['sprites']['other']['official-artwork']['front_default'] as String?
                      ?? detail['sprites']['front_default'] as String?;

        return PokemonModel(
          id: id,
          name: name,
          imageUrl: imageUrl,
          typeNames: typeNames,
        );
      }
    } catch (e) {
    }
    return PokemonModel(id: id, name: name, imageUrl: null, typeNames: null);
  }

  @override
  Future<PokemonDetailModel> fetchPokemonDetail(String nameOrId) async {
    final response = await api.fetchPokemonDetail(nameOrId);
    if (response.statusCode == 200) {
      final data = response.data as Map<String, dynamic>;

      final typesData = data['types'] as List<dynamic>;
      final types = typesData.map((t) {
        final typeData = t['type'] as Map<String, dynamic>;
        return PokemonType(
          name: typeData['name'] as String,
          slot: t['slot'] as int,
        );
      }).toList();

      final abilitiesData = data['abilities'] as List<dynamic>;
      final abilities = abilitiesData.map((a) {
        final abilityData = a['ability'] as Map<String, dynamic>;
        return PokemonAbility(
          name: abilityData['name'] as String,
          isHidden: a['is_hidden'] as bool,
          slot: a['slot'] as int,
        );
      }).toList();

      final statsData = data['stats'] as List<dynamic>;
      final stats = statsData.map((s) {
        final statData = s['stat'] as Map<String, dynamic>;
        final statName = _getStatName(statData['name'] as String);
        return PokemonStat(
          name: statData['name'] as String,
          baseStat: s['base_stat'] as int,
          statName: statName,
        );
      }).toList();

      final imageUrl = data['sprites']['other']['official-artwork']['front_default'] as String?
                    ?? data['sprites']['front_default'] as String?;

      String? description;
      String? category;
      double genderRatio = -1.0;
      List<String> weaknesses = [];

      try {
        final speciesResponse = await api.fetchPokemonSpecies(nameOrId);
        if (speciesResponse.statusCode == 200) {
          final speciesData = speciesResponse.data as Map<String, dynamic>;

          final flavorTextEntries = speciesData['flavor_text_entries'] as List<dynamic>;
          final englishEntry = flavorTextEntries.firstWhere(
            (entry) => (entry['language'] as Map<String, dynamic>)['name'] == 'en',
            orElse: () => null,
          );
          if (englishEntry != null) {
            description = (englishEntry['flavor_text'] as String).replaceAll('\f', ' ');
          }

          final genderRate = speciesData['gender_rate'] as int?;
          if (genderRate != null && genderRate >= 0) {
            genderRatio = 1.0 - (genderRate / 8.0);
          }

          final genus = speciesData['genera'] as List<dynamic>?;
          if (genus != null && genus.isNotEmpty) {
            final englishGenus = genus.firstWhere(
              (g) => (g['language'] as Map<String, dynamic>)['name'] == 'en',
              orElse: () => null,
            );
            if (englishGenus != null) {
              category = englishGenus['genus'] as String;
            }
          }
        }
      } catch (e) {
      }

      weaknesses = _calculateWeaknesses(types.map((t) => t.name).toList());

      return PokemonDetailModel(
        id: data['id'] as int,
        name: data['name'] as String,
        height: (data['height'] as int).toDouble(),
        weight: (data['weight'] as int).toDouble(),
        types: types,
        abilities: abilities,
        stats: stats,
        weaknesses: weaknesses,
        genderRatio: genderRatio,
        category: category,
        imageUrl: imageUrl,
        description: description,
      );
    }
    throw DioException(requestOptions: response.requestOptions, response: response);
  }

  String _getStatName(String statName) {
    switch (statName) {
      case 'hp':
        return 'HP';
      case 'attack':
        return 'Ataque';
      case 'defense':
        return 'Defensa';
      case 'special-attack':
        return 'At. Esp.';
      case 'special-defense':
        return 'Def. Esp.';
      case 'speed':
        return 'Velocidad';
      default:
        return statName;
    }
  }

  List<String> _calculateWeaknesses(List<String> types) {
    final typeWeaknesses = {
      'normal': ['fighting'],
      'fire': ['water', 'ground', 'rock'],
      'water': ['electric', 'grass'],
      'electric': ['ground'],
      'grass': ['fire', 'ice', 'poison', 'flying', 'bug'],
      'ice': ['fire', 'fighting', 'rock', 'steel'],
      'fighting': ['flying', 'psychic', 'fairy'],
      'poison': ['ground', 'psychic'],
      'ground': ['water', 'grass', 'ice'],
      'flying': ['electric', 'ice', 'rock'],
      'psychic': ['bug', 'ghost', 'dark'],
      'bug': ['fire', 'flying', 'rock'],
      'rock': ['water', 'grass', 'fighting', 'ground', 'steel'],
      'ghost': ['ghost', 'dark'],
      'dragon': ['ice', 'dragon', 'fairy'],
      'steel': ['fire', 'fighting', 'ground'],
      'fairy': ['poison', 'steel'],
    };

    final weaknessesMap = <String, int>{};

    for (final type in types) {
      final weaknesses = typeWeaknesses[type.toLowerCase()] ?? [];
      for (final weakness in weaknesses) {
        weaknessesMap[weakness] = (weaknessesMap[weakness] ?? 0) + 1;
      }
    }

    final result = <String>[];
    for (final entry in weaknessesMap.entries) {
      if (entry.value >= 1) {
        result.add(entry.key);
      }
    }

    return result;
  }
}

