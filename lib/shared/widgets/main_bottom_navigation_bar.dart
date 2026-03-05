import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_texts.dart';
import '../../core/router/app_router.dart';

/// BottomNavigationBar reutilizable para toda la aplicación
class MainBottomNavigationBar extends StatelessWidget {
  final int currentIndex;

  const MainBottomNavigationBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      onTap: (index) => _handleTap(context, index),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.apps),
          label: AppTexts.pokedex,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.map),
          label: AppTexts.regionsTitle,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite),
          label: AppTexts.favorites,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: AppTexts.profile,
        ),
      ],
    );
  }

  void _handleTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        AppRouter.goHome(context);
        break;
      case 1:
        AppRouter.goToRegions(context);
        break;
      case 2:
        AppRouter.goToFavorites(context);
        break;
      case 3:
        AppRouter.goToProfile(context);
        break;
    }
  }
}
