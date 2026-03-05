import 'package:flutter/material.dart';

import '../../core/constants/app_config.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: RotationTransition(
          turns: Tween<double>(begin: 0, end: 1).animate(_controller),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.8, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(AssetKey.loaderImage, width: 160, height: 160, fit: BoxFit.contain),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
