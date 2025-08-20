import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../i18n.dart';
import '../services/recommendation_service.dart';
import '../services/pdf_service.dart';
import 'catalog.dart';
import 'detail.dart';

class ResultsScreen extends ConsumerWidget {
  static const route = '/results';
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(langProvider);
    final strings = ref.watch(stringsProvider(lang));
    final reco = ref.watch(recoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: strings.when(
        data: (s) => Padding(
          padding: const EdgeInsets.all(16),
          child: reco.when(
            data: (r) {
              if (r == null) return const Center(child: Text('Sin resultados'));
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t(s,'res_title'), style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text('${t(s,"route")}: ${r.route == "tecnica" ? t(s,"route_tec") : t(s,"route_pro")}'),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      itemCount: r.careers.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final c = r.careers[i];
                        return Card(
                          child: ListTile(
                            title: Text(c.title),
                            subtitle: Text('${c.duration} · ${c.area} · ${t(s,"saturation")}: ${c.saturation}'),
                            trailing: Wrap(spacing: 8, children: [
                              OutlinedButton(onPressed: (){
                                Navigator.pushNamed(context, DetailScreen.route, arguments: c);
                              }, child: Text(t(s,'view_detail'))),
                            ]),
                          ),
                        );
                      },
                    ),
                  ),
                  Row(
                    children: [
                      FilledButton(onPressed: () async {
                        await PdfService.shareDemo(context, reco: r, lang: lang);
                      }, child: Text(t(s,'download_pdf'))),
                      const SizedBox(width: 12),
                      OutlinedButton(onPressed: (){
                        Navigator.pushNamed(context, CatalogScreen.route);
                      }, child: Text(t(s,'explore_more'))),
                    ],
                  )
                ],
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e,_) => Center(child: Text('Error: $e')),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e,_) => Center(child: Text('Error: $e'))
      ),
    );
  }
}
