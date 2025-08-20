import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/career_repository.dart';
import '../models/career.dart';
import 'detail.dart';

class CatalogScreen extends ConsumerStatefulWidget {
  static const route = '/catalog';
  const CatalogScreen({super.key});

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  String? filter;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Explorar carreras (demo)')),
      body: FutureBuilder<List<Career>>(
        future: ref.read(repoProvider).loadAll(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!
              .where((c) => filter==null || c.area == filter)
              .toList();
          final areas = ['Salud','TIC','Gestión','Educación','Construcción','Industria','Servicios','Medioambiente','Seguridad'];
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(spacing: 8, runSpacing: 8, children: [
                  ...areas.map((a)=> ChoiceChip(label: Text(a), selected: filter==a, onSelected: (_){ setState(()=> filter = a); })),
                  ChoiceChip(label: const Text('Todas'), selected: filter==null, onSelected: (_){ setState(()=> filter = null); }),
                ]),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 1, childAspectRatio: 3.2),
                    itemCount: list.length,
                    itemBuilder: (_, i){
                      final c = list[i];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(c.title, style: Theme.of(context).textTheme.titleMedium),
                                  const SizedBox(height: 4),
                                  Text('${c.duration} · ${c.area}'),
                                  const SizedBox(height: 4),
                                  Expanded(child: Text(c.desc, maxLines: 2, overflow: TextOverflow.ellipsis)),
                                  Wrap(spacing: 6, children: [
                                    Chip(label: Text('Saturación: ${c.saturation}')),
                                    Chip(label: Text(c.route == 'tecnica' ? 'Ruta técnica' : 'Ruta profesional')),
                                  ]),
                                ],
                              )),
                              const SizedBox(width: 8),
                              OutlinedButton(onPressed: (){
                                Navigator.pushNamed(context, DetailScreen.route, arguments: c);
                              }, child: const Text('Ver detalle'))
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
