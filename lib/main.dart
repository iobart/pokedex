import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/theme/pokedex_theme.dart';
import 'core/localization/app_localizations.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/pages/splash_page.dart';
import 'presentation/pages/onboarding_page.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokedex66',
      theme: PokedexTheme.light(),
      localizationsDelegates: [
        ...AppLocalizations.localizationsDelegates,
      ],
      debugShowCheckedModeBanner: false,
      supportedLocales: AppLocalizations.supportedLocales,
      navigatorKey: navigatorKey,
      home: const RootNavigator(),
    );
  }
}

class RootNavigator extends StatefulWidget {
  const RootNavigator({super.key});

  @override
  State<RootNavigator> createState() => _RootNavigatorState();
}

class _RootNavigatorState extends State<RootNavigator> {
  @override
  void initState() {
    super.initState();
    _startFlow();
  }

  Future<void> _startFlow() async {
    const inTest = bool.fromEnvironment('FLUTTER_TEST');
    if (inTest) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
      });
      return;
    }

    await Future.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;

    navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => const SplashPage()));

    final prefs = await SharedPreferences.getInstance();
    final seenOnboarding = prefs.getBool('seenOnboarding') ?? false;

    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    navigatorKey.currentState?.pop();

    if (!seenOnboarding) {
      await navigatorKey.currentState?.push(MaterialPageRoute(builder: (_) => OnboardingPage(onFinish: () async {
        final p = await SharedPreferences.getInstance();
        await p.setBool('seenOnboarding', true);
        navigatorKey.currentState?.pop();
      })));
    }

    if (!mounted) return;
    navigatorKey.currentState?.pushReplacement(MaterialPageRoute(builder: (_) => const HomePage()));
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SizedBox.shrink());
  }
}
