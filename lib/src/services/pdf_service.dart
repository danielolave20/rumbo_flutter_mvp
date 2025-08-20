import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/recommendation.dart';

class PdfService {
  static Future<void> shareDemo(BuildContext context, {required Recommendation reco, required String lang}) async {
    final doc = pw.Document();
    final now = DateTime.now();
    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(color: PdfColors.blue300),
            child: pw.Text('Informe de Orientación Vocacional – RUMBO', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          ),
          pw.SizedBox(height: 12),
          pw.Text('Fecha: ${now.toIso8601String().substring(0,10)}'),
          pw.Text('Versión de datos: Demo local'),
          pw.SizedBox(height: 12),
          pw.Text('Ruta sugerida: ${reco.route.toUpperCase()}'),
          pw.SizedBox(height: 8),
          pw.Text('Carreras recomendadas:'),
          ...reco.careers.asMap().entries.map((e){
            final c = e.value;
            return pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(height: 8),
                pw.Text('${e.key+1}) ${c.title} — ${c.duration} — Saturación: ${c.saturation}', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.Bullet(text: c.desc),
                pw.Text('Áreas clave:'),
                pw.Bullet(text: c.areas.join(', ')),
                pw.Text('Continuidad: ${c.path}'),
              ]
            );
          }),
          pw.SizedBox(height: 12),
          pw.Text('Este informe es una muestra. Las recomendaciones reales se generan desde tus respuestas y datos actualizados.' , style: const pw.TextStyle(fontSize: 9)),
        ],
      ),
    );
    final bytes = await doc.save();
    await Printing.sharePdf(bytes: Uint8List.fromList(bytes), filename: 'RUMBO_informe.pdf');
  }
}
