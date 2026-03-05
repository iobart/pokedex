import 'package:flutter/material.dart';
import '../../data/models/pokemon_model.dart';

class PokedexCard extends StatelessWidget {
  final PokemonModel pokemon;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onTap;

  const PokedexCard({
    super.key,
    required this.pokemon,
    this.isFavorite = false,
    this.onToggleFavorite,
    this.onTap,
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
  Widget build(BuildContext context) {
    final primaryType = pokemon.typeNames?.first ?? 'normal';
    final bgColor = _getTypeBackgroundColor(primaryType);
    final intenseColor = _getTypeIntenseColor(primaryType);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '#${pokemon.id.toString().padLeft(3, '0')}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pokemon.name.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: (pokemon.typeNames ?? []).map((type) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: _getTypeColor(type),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _getTypeIcon(type),
                                size: 12,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                type.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 9,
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
                  ],
                ),
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 85,
                    height: 85,
                    decoration: BoxDecoration(
                      color: intenseColor,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.5),
                        width: 2,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Icon(
                            _getTypeIcon(primaryType),
                            size: 50,
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: pokemon.imageUrl != null
                              ? Image.network(
                                  pokemon.imageUrl!,
                                  fit: BoxFit.cover,
                                  width: 85,
                                  height: 85,
                                  loadingBuilder: (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded /
                                                loadingProgress.expectedTotalBytes!
                                            : null,
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(
                                      Icons.catching_pokemon,
                                      color: Colors.white70,
                                      size: 32,
                                    );
                                  },
                                )
                              : Icon(
                                  Icons.catching_pokemon,
                                  color: Colors.white70,
                                  size: 32,
                                ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: onToggleFavorite?.call,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                          size: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

