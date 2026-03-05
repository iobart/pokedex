import 'package:flutter/material.dart';

/// Colores principales de la aplicación
class AppColors {
  AppColors._();

  /// Color primario - Rojo Pokémon
  static const Color primary = Color(0xFFEF5350);
  
  /// Color primario oscuro
  static const Color primaryDark = Color(0xFFE53935);
  
  /// Color de fondo
  static const Color background = Color(0xFFF5F5F5);
  
  /// Colores de tipos de Pokémon
  static const Map<String, Color> typeColors = {
    'grass': Color(0xFF78C850),
    'fire': Color(0xFFF08030),
    'water': Color(0xFF6890F0),
    'bug': Color(0xFFA8B820),
    'normal': Color(0xFFA8A878),
    'poison': Color(0xFFA040A0),
    'electric': Color(0xFFF8D030),
    'ground': Color(0xFFE0C068),
    'fairy': Color(0xFFEE99AC),
    'fighting': Color(0xFFC03028),
    'psychic': Color(0xFFF85888),
    'rock': Color(0xFFB8A038),
    'ghost': Color(0xFF705898),
    'ice': Color(0xFF98D8D8),
    'dragon': Color(0xFF7038F8),
    'flying': Color(0xFFA890F0),
    'steel': Color(0xFFB8B8D0),
    'dark': Color(0xFF705848),
  };

  /// Colores de fondo por tipo
  static const Map<String, Color> typeBackgroundColors = {
    'grass': Color(0xFFC8E6C9),
    'fire': Color(0xFFFFCCBC),
    'water': Color(0xFFBBDEFB),
    'bug': Color(0xFFDCEDC8),
    'normal': Color(0xFFE0E0E0),
    'poison': Color(0xFFE1BEE7),
    'electric': Color(0xFFFFF9C4),
    'ground': Color(0xFFF0F4C3),
    'fairy': Color(0xFFF8BBD0),
    'fighting': Color(0xFFFFCDD2),
    'psychic': Color(0xFFF8BBD0),
    'rock': Color(0xFFF0F4C3),
    'ghost': Color(0xFFD1C4E9),
    'ice': Color(0xFFB2EBF2),
    'dragon': Color(0xFFD1C4E9),
    'flying': Color(0xFFC5CAE9),
    'steel': Color(0xFFCFD8DC),
    'dark': Color(0xFFD7CCC8),
  };

  /// Colores intensos por tipo
  static const Map<String, Color> typeIntenseColors = {
    'grass': Color(0xFF66BB6A),
    'fire': Color(0xFFFF7043),
    'water': Color(0xFF42A5F5),
    'bug': Color(0xFF9CCC65),
    'normal': Color(0xFFBDBDBD),
    'poison': Color(0xFFAB47BC),
    'electric': Color(0xFFFFCA28),
    'ground': Color(0xFFD4E157),
    'fairy': Color(0xFFF48FB1),
    'fighting': Color(0xFFEF5350),
    'psychic': Color(0xFFEC407A),
    'rock': Color(0xFFD4E157),
    'ghost': Color(0xFF7E57C2),
    'ice': Color(0xFF4DD0E1),
    'dragon': Color(0xFF7E57C2),
    'flying': Color(0xFF7986CB),
    'steel': Color(0xFF90A4AE),
    'dark': Color(0xFF795548),
  };

  /// Obtener color por tipo
  static Color getTypeColor(String type) {
    return typeColors[type.toLowerCase()] ?? const Color(0xFF9CA3AF);
  }

  /// Obtener color de fondo por tipo
  static Color getTypeBackgroundColor(String type) {
    return typeBackgroundColors[type.toLowerCase()] ?? const Color(0xFFE0E0E0);
  }

  /// Obtener color intenso por tipo
  static Color getTypeIntenseColor(String type) {
    return typeIntenseColors[type.toLowerCase()] ?? const Color(0xFF9E9E9E);
  }

  /// Obtener color de estadística según valor
  static Color getStatColor(int value) {
    if (value < 50) return Colors.red;
    if (value < 80) return Colors.orange;
    if (value < 100) return Colors.yellow[700]!;
    if (value < 120) return Colors.lightGreen;
    return Colors.green;
  }
}
