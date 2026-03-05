import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../../data/models/pokemon_model.dart';

/// Provider that holds the list of favorite pokemon data
final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<PokemonModel>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<List<PokemonModel>> {
  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getString('favorites') ?? '[]';
    final List<dynamic> decoded = jsonDecode(favoritesJson);
    state = decoded.map((e) {
      final data = e as Map<String, dynamic>;
      return PokemonModel(
        id: data['id'] as int,
        name: data['name'] as String,
        imageUrl: data['imageUrl'] as String?,
        typeNames: data['typeNames'] != null 
            ? (data['typeNames'] as List<dynamic>).map((t) => t as String).toList()
            : null,
      );
    }).toList();
  }

  Future<void> addFavorite(PokemonModel pokemon) async {
    if (!state.any((p) => p.id == pokemon.id)) {
      state = [...state, pokemon];
      await _saveFavorites();
    }
  }

  Future<void> removeFavorite(int pokemonId) async {
    state = state.where((p) => p.id != pokemonId).toList();
    await _saveFavorites();
  }

  Future<void> toggleFavorite(PokemonModel pokemon) async {
    if (state.any((p) => p.id == pokemon.id)) {
      await removeFavorite(pokemon.id);
    } else {
      await addFavorite(pokemon);
    }
  }

  bool isFavorite(int pokemonId) {
    return state.any((p) => p.id == pokemonId);
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = state.map((p) => {
      'id': p.id,
      'name': p.name,
      'imageUrl': p.imageUrl,
      'typeNames': p.typeNames,
    }).toList();
    await prefs.setString('favorites', jsonEncode(jsonList));
  }
}
