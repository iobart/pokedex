import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

/// Badge para mostrar el tipo de Pokémon
class TypeBadge extends StatelessWidget {
  final String type;
  final bool showIcon;
  final double fontSize;

  const TypeBadge({
    super.key,
    required this.type,
    this.showIcon = true,
    this.fontSize = 9,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.getTypeColor(type),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showIcon) ...[
            Icon(
              _getTypeIcon(type),
              size: 12,
              color: Colors.white,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            type.toUpperCase(),
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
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
}

/// Lista de badges para múltiples tipos
class TypeBadges extends StatelessWidget {
  final List<String> types;

  const TypeBadges({
    super.key,
    required this.types,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: types.map((type) => TypeBadge(type: type)).toList(),
    );
  }
}
