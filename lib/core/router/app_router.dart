import 'package:flutter/material.dart';

import '../../presentation/pages/home_page.dart';
import '../../presentation/pages/favorites_page.dart';
import '../../presentation/pages/profile_page.dart';
import '../../presentation/pages/regions_page.dart';
import '../../presentation/pages/pokemon_detail_page.dart';

/// Enrutador centralizado de la aplicación
class AppRouter {
  AppRouter._();

  /// Rutas con nombre
  static const String home = '/';
  static const String favorites = '/favorites';
  static const String profile = '/profile';
  static const String regions = '/regions';
  static const String pokemonDetail = '/pokemon-detail';

  /// Generar rutas con nombre
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _buildRoute(const HomePage(), settings);
      case favorites:
        return _buildRoute(const FavoritesPage(), settings);
      case profile:
        return _buildRoute(const ProfilePage(), settings);
      case regions:
        return _buildRoute(const RegionsPage(), settings);
      case pokemonDetail:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          PokemonDetailPage(pokemonName: args?['pokemonName'] ?? ''),
          settings,
        );
      default:
        return _buildRoute(const HomePage(), settings);
    }
  }

  /// Construir ruta con animación personalizada
  static PageRouteBuilder<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }

  /// Navegar a home
  static void goHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      home,
      (route) => route.isFirst,
    );
  }

  /// Navegar a favoritos
  static void goToFavorites(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      favorites,
      (route) => route.isFirst,
    );
  }

  /// Navegar a perfil
  static void goToProfile(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      profile,
      (route) => route.isFirst,
    );
  }

  /// Navegar a regiones
  static void goToRegions(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      regions,
      (route) => route.isFirst,
    );
  }

  /// Navegar a detalle de Pokémon
  static void goToPokemonDetail(BuildContext context, String pokemonName) {
    Navigator.pushNamed(
      context,
      pokemonDetail,
      arguments: {'pokemonName': pokemonName},
    );
  }
}
