import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../i18n.dart';
import '../providers/test_state.dart';
import '../services/recommendation_service.dart';
import 'results.dart';

class TestScreen extends ConsumerWidget {
  static const route = '/test';
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(langProvider);
    final strings = ref.watch(stringsProvider(lang));
    final test = ref.watch(testProvider);
    final notifier = ref.read(testProvider.notifier);
    final total = stages.length;
    final pct = (test.index / total).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(title: const Text('Test vocacional')),
      body: strings.when(
        data: (s) {
          final idx = test.index < total ? test.index : total-1;
          final stage = stages[idx];
          final selected = test.map[stage.key] ?? [];
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t(s,'test_hint')),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(value: pct),
                ),
                const SizedBox(height: 16),
                Text(stage.key.toUpperCase(), style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: stage.options.map((o){
                    final active = selected.contains(o);
                    return FilterChip(
                      selected: active,
                      onSelected: (_) => notifier.toggle(stage.key, o),
                      label: Text(o));
                  }).toList(),
                ),
                const Spacer(),
                Row(
                  children: [
                    OutlinedButton(onPressed: (){
                      if (test.index == 0) { Navigator.pop(context); } else { notifier.prev(); }
                    }, child: Text(t(s,'back'))),
                    const Spacer(),
                    FilledButton(onPressed: () async {
                      if (test.index < total-1) { notifier.next(); }
                      else {
                        // compute results
                        await ref.read(recoProvider.notifier).compute(test.map);
                        if (context.mounted) {
                          Navigator.pushReplacementNamed(context, ResultsScreen.route);
                        }
                      }
                    }, child: Text(test.index < total-1 ? t(s,'next') : 'Finalizar')),
                  ],
                )
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e,_) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
