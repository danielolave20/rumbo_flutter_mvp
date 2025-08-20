import 'package:flutter/material.dart';
import '../models/career.dart';

class DetailScreen extends StatelessWidget {
  static const route = '/detail';
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = ModalRoute.of(context)!.settings.arguments as Career;
    Color badgeColor(String level) {
      switch (level) {
        case 'baja': return Colors.green;
        case 'media': return Colors.amber;
        default: return Colors.red;
      }
    }
    return Scaffold(
      appBar: AppBar(title: Text(c.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Row(children: [
              Chip(label: Text('Saturación: ${c.saturation}'), backgroundColor: badgeColor(c.saturation).withOpacity(.15)),
              const SizedBox(width: 8),
              Chip(label: Text(c.route == 'tecnica' ? 'Ruta técnica' : 'Ruta profesional')),
            ]),
            const SizedBox(height: 12),
            Text(c.desc),
            const SizedBox(height: 12),
            Text('Áreas clave', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            ...c.areas.map((e) => Text('• $e')),
            const SizedBox(height: 12),
            Text('Salidas laborales', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            ...c.outs.map((e) => Text('• $e')),
            const SizedBox(height: 12),
            Text('Continuidad de estudios', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(c.path),
          ],
        ),
      ),
    );
  }
}
