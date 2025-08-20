import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../i18n.dart';
import 'test.dart';
import 'catalog.dart';

class HomeScreen extends ConsumerWidget {
  static const route = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(langProvider);
    final strings = ref.watch(stringsProvider(lang));
    return Scaffold(
      appBar: AppBar(title: const Text('RUMBO')),
      body: strings.when(
        data: (s) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t(s,'home_title'), style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 6),
              Text(t(s,'home_sub'), style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(child: FilledButton(
                  onPressed: () => Navigator.pushNamed(context, TestScreen.route),
                  child: Text(t(s,'home_cta_test')),
                )),
                const SizedBox(width: 12),
                Expanded(child: OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, CatalogScreen.route),
                  child: Text(t(s,'home_cta_browse')),
                )),
              ]),
              const SizedBox(height: 20),
              Wrap(spacing: 8, runSpacing: 8, children: const [
                Chip(label: Text('Datos demo locales')),
                Chip(label: Text('Modo offline')),
              ]),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e,_) => Center(child: Text('Error: $e'))
      ),
    );
  }
}
