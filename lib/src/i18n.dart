import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final langProvider = StateProvider<String>((ref) => 'es');
final stringsProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, lang) async {
  final raw = await rootBundle.loadString('assets/i18n/$lang.json');
  return json.decode(raw) as Map<String, dynamic>;
});

String t(Map<String, dynamic> s, String key) => (s[key] ?? key).toString();
