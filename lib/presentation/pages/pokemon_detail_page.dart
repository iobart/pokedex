import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/pokemon_model.dart';
import '../providers/pokemon_provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/skeleton_loader.dart';

class PokemonDetailPage extends ConsumerWidget {
  final String pokemonName;

  const PokemonDetailPage({
    super.key,
    required this.pokemonName,
  });

  Color _getTypeColor(String type) {
    final typeColors = {
      'grass': const Color(0xFF78C850),
      'fire': const Color(0xFFF08030),
      'water': const Color(0xFF6890F0),
      'bug': const Color(0xFFA8B820),
      'normal': const Color(0xFFA8A878),
      'poison': const Color(0xFFA040A0),
      'electric': const Color(0xFFF8D030),
      'ground': const Color(0xFFE0C068),
      'fairy': const Color(0xFFEE99AC),
      'fighting': const Color(0xFFC03028),
      'psychic': const Color(0xFFF85888),
      'rock': const Color(0xFFB8A038),
      'ghost': const Color(0xFF705898),
      'ice': const Color(0xFF98D8D8),
      'dragon': const Color(0xFF7038F8),
      'flying': const Color(0xFFA890F0),
      'steel': const Color(0xFFB8B8D0),
      'dark': const Color(0xFF705848),
    };
    return typeColors[type.toLowerCase()] ?? const Color(0xFF9CA3AF);
  }

  Color _getTypeBackgroundColor(String type) {
    final typeBgColors = {
      'grass': const Color(0xFFC8E6C9),
      'fire': const Color(0xFFFFCCBC),
      'water': const Color(0xFFBBDEFB),
      'bug': const Color(0xFFDCEDC8),
      'normal': const Color(0xFFE0E0E0),
      'poison': const Color(0xFFE1BEE7),
      'electric': const Color(0xFFFFF9C4),
      'ground': const Color(0xFFF0F4C3),
      'fairy': const Color(0xFFF8BBD0),
      'fighting': const Color(0xFFFFCDD2),
      'psychic': const Color(0xFFF8BBD0),
      'rock': const Color(0xFFF0F4C3),
      'ghost': const Color(0xFFD1C4E9),
      'ice': const Color(0xFFB2EBF2),
      'dragon': const Color(0xFFD1C4E9),
      'flying': const Color(0xFFC5CAE9),
      'steel': const Color(0xFFCFD8DC),
      'dark': const Color(0xFFD7CCC8),
    };
    return typeBgColors[type.toLowerCase()] ?? const Color(0xFFE0E0E0);
  }

  Color _getTypeIntenseColor(String type) {
    final typeIntenseColors = {
      'grass': const Color(0xFF66BB6A),
      'fire': const Color(0xFFFF7043),
      'water': const Color(0xFF42A5F5),
      'bug': const Color(0xFF9CCC65),
      'normal': const Color(0xFFBDBDBD),
      'poison': const Color(0xFFAB47BC),
      'electric': const Color(0xFFFFCA28),
      'ground': const Color(0xFFD4E157),
      'fairy': const Color(0xFFF48FB1),
      'fighting': const Color(0xFFEF5350),
      'psychic': const Color(0xFFEC407A),
      'rock': const Color(0xFFD4E157),
      'ghost': const Color(0xFF7E57C2),
      'ice': const Color(0xFF4DD0E1),
      'dragon': const Color(0xFF7E57C2),
      'flying': const Color(0xFF7986CB),
      'steel': const Color(0xFF90A4AE),
      'dark': const Color(0xFF795548),
    };
    return typeIntenseColors[type.toLowerCase()] ?? const Color(0xFF9E9E9E);
  }

  IconData _getTypeIcon(String type) {
    final typeIcons = {
      'grass': Icons.eco,
      'fire': Icons.local_fire_department,
      'water': Icons.water_drop,
      'bug': Icons.pets,
      'normal': Icons.star,
      'poison': Icons.biotech,
      'electric': Icons.bolt,
      'ground': Icons.terrain,
      'fairy': Icons.auto_fix_high,
      'fighting': Icons.sports_mma,
      'psychic': Icons.psychology,
      'rock': Icons.terrain,
      'ghost': Icons.visibility,
      'ice': Icons.ac_unit,
      'dragon': Icons.water,
      'flying': Icons.flight,
      'steel': Icons.build,
      'dark': Icons.dark_mode,
    };
    return typeIcons[type.toLowerCase()] ?? Icons.star;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(pokemonDetailProvider(pokemonName));

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: detailAsync.when(
        data: (detail) {
          final primaryType = detail.types.first.name;
          final bgColor = _getTypeBackgroundColor(primaryType);
          final intenseColor = _getTypeIntenseColor(primaryType);
          final favorites = ref.watch(favoritesProvider);
          final isFavorite = favorites.any((p) => p.id == detail.id);

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 300,
                floating: false,
                pinned: true,
                backgroundColor: bgColor,
                leading: IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back, size: 20),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: GestureDetector(
                      onTap: () {
                        final pokemon = PokemonModel(
                          id: detail.id,
                          name: detail.name,
                          imageUrl: detail.imageUrl,
                          typeNames: detail.types.map((t) => t.name).toList(),
                        );
                        ref.read(favoritesProvider.notifier).toggleFavorite(pokemon);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    color: bgColor,
                    child: Stack(
                      children: [
                        Center(
                          child: Icon(
                            _getTypeIcon(primaryType),
                            size: 200,
                            color: Colors.white.withOpacity(0.1),
                          ),
                        ),
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 40),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: intenseColor,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.5),
                                      width: 3,
                                    ),
                                  ),
                                  child: pokemonName.isNotEmpty
                                      ? Image.network(
                                          detail.imageUrl ?? '',
                                          width: 200,
                                          height: 200,
                                          fit: BoxFit.cover,
                                          loadingBuilder: (context, child, loadingProgress) {
                                            if (loadingProgress == null) return child;
                                            return const Center(
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Colors.white,
                                              ),
                                            );
                                          },
                                          errorBuilder: (context, error, stackTrace) {
                                            return Icon(
                                              Icons.catching_pokemon,
                                              color: Colors.white70,
                                              size: 80,
                                            );
                                          },
                                        )
                                      : Icon(
                                          Icons.catching_pokemon,
                                          color: Colors.white70,
                                          size: 80,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '#${detail.id.toString().padLeft(3, '0')}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              detail.name.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: detail.types.map((type) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _getTypeColor(type.name),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _getTypeIcon(type.name),
                                  size: 14,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  type.name.toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      if (detail.description != null && detail.description!.isNotEmpty) ...[
                        const Text(
                          'Acerca de',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          detail.description!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (detail.category != null && detail.category!.isNotEmpty) ...[
                                  const Text(
                                    'Categoría',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.info_outline,
                                          color: Colors.grey[600],
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            detail.category!,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (detail.abilities.isNotEmpty) ...[
                                  const Text(
                                    'Habilidades',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.05),
                                          blurRadius: 10,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.auto_fix_high,
                                          color: Colors.grey[600],
                                          size: 24,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            detail.abilities.first.name.toUpperCase().replaceAll('-', ' '),
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Altura',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.straighten,
                                        color: Colors.grey[600],
                                        size: 24,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        '${(detail.height / 10).toStringAsFixed(1)} m',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Peso',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 10,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.monitor_weight,
                                        color: Colors.grey[600],
                                        size: 24,
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        '${(detail.weight / 10).toStringAsFixed(1)} kg',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      if (detail.weaknesses.isNotEmpty) ...[
                        const Text(
                          'Debilidades',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: detail.weaknesses.map((weakness) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.red[200]!,
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.warning_amber_rounded,
                                    size: 14,
                                    color: Colors.red[700],
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    weakness.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 24),
                      ],
                      if (detail.genderRatio != -1.0) ...[
                        const Text(
                          'Género',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.male,
                                    size: 20,
                                    color: Colors.blue,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: detail.genderRatio,
                                        backgroundColor: Colors.grey[300],
                                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                                        minHeight: 10,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${(detail.genderRatio * 100).toInt()}%',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.female,
                                    size: 20,
                                    color: Colors.pink,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: 1.0 - detail.genderRatio,
                                        backgroundColor: Colors.grey[300],
                                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.pink),
                                        minHeight: 10,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${((1.0 - detail.genderRatio) * 100).toInt()}%',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.pink,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const DetailSkeleton(),
        error: (error, stack) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Error al cargar detalles',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black38,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
