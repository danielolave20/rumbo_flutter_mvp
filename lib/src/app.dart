import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'i18n.dart';
import 'screens/home.dart';
import 'screens/onboarding.dart';
import 'screens/test.dart';
import 'screens/results.dart';
import 'screens/detail.dart';
import 'screens/catalog.dart';

class RumboApp extends ConsumerWidget {
  const RumboApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(langProvider);
    return MaterialApp(
      title: 'RUMBO',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF38BDF8), brightness: Brightness.dark),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      locale: Locale(lang),
      home: const OnboardingScreen(),
      routes: {
        HomeScreen.route: (_) => const HomeScreen(),
        TestScreen.route: (_) => const TestScreen(),
        ResultsScreen.route: (_) => const ResultsScreen(),
        DetailScreen.route: (_) => const DetailScreen(),
        CatalogScreen.route: (_) => const CatalogScreen(),
      },
    );
  }
}
