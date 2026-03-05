/// Tipos de Pokémon con sus nombres en español
class PokemonTypes {
  PokemonTypes._();

  static const List<Map<String, String>> types = [
    {'name': 'normal', 'label': 'Normal'},
    {'name': 'fire', 'label': 'Fuego'},
    {'name': 'water', 'label': 'Agua'},
    {'name': 'electric', 'label': 'Eléctrico'},
    {'name': 'grass', 'label': 'Planta'},
    {'name': 'ice', 'label': 'Hielo'},
    {'name': 'fighting', 'label': 'Lucha'},
    {'name': 'poison', 'label': 'Veneno'},
    {'name': 'ground', 'label': 'Tierra'},
    {'name': 'flying', 'label': 'Volador'},
    {'name': 'psychic', 'label': 'Psíquico'},
    {'name': 'bug', 'label': 'Bicho'},
    {'name': 'rock', 'label': 'Roca'},
    {'name': 'ghost', 'label': 'Fantasma'},
    {'name': 'dragon', 'label': 'Dragón'},
    {'name': 'steel', 'label': 'Acero'},
    {'name': 'fairy', 'label': 'Hada'},
  ];

  /// Obtener etiqueta en español por nombre
  static String getLabel(String name) {
    final type = types.firstWhere(
      (t) => t['name'] == name.toLowerCase(),
      orElse: () => {'label': name},
    );
    return type['label'] ?? name;
  }

  /// Obtener todos los nombres
  static List<String> getNames() {
    return types.map((t) => t['name'] as String).toList();
  }
}

/// Debilidades por tipo
class TypeWeaknesses {
  TypeWeaknesses._();

  static const Map<String, List<String>> weaknesses = {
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

  /// Calcular debilidades para una lista de tipos
  static List<String> calculateWeaknesses(List<String> types) {
    final weaknessesMap = <String, int>{};

    for (final type in types) {
      final typeWeaknesses = weaknesses[type.toLowerCase()] ?? [];
      for (final weakness in typeWeaknesses) {
        weaknessesMap[weakness] = (weaknessesMap[weakness] ?? 0) + 1;
      }
    }

    return weaknessesMap.keys.toList();
  }
}
