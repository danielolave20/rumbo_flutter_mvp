import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../i18n.dart';
import 'home.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(langProvider);
    final strings = ref.watch(stringsProvider(lang));
    return Scaffold(
      appBar: AppBar(
        title: const Text('RUMBO · Onboarding'),
        actions: [
          TextButton(
            onPressed: () => ref.read(langProvider.notifier).state = 'es',
            child: Text('ES', style: TextStyle(fontWeight: lang=='es'?FontWeight.bold:FontWeight.normal)),
          ),
          TextButton(
            onPressed: () => ref.read(langProvider.notifier).state = 'en',
            child: Text('EN', style: TextStyle(fontWeight: lang=='en'?FontWeight.bold:FontWeight.normal)),
          ),
        ],
      ),
      body: strings.when(
        data: (s) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t(s,'ob_title'), style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(t(s,'ob_desc'), style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t(s,'ob_h3_1'), style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(t(s,'ob_p_1')),
                      const SizedBox(height: 12),
                      Text(t(s,'ob_h3_2'), style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(t(s,'ob_p_2')),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(onPressed: (){
                    Navigator.pushReplacementNamed(context, HomeScreen.route);
                  }, child: Text(t(s,'skip'))),
                  FilledButton(onPressed: (){
                    Navigator.pushReplacementNamed(context, HomeScreen.route);
                  }, child: Text(t(s,'start'))),
                ],
              )
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e,_) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
