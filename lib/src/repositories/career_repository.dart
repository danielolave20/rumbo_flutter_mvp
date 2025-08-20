import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/career.dart';

class CareerRepository {
  List<Career>? _cache;

  Future<List<Career>> loadAll() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/data/careers.json');
    final list = (json.decode(raw) as List).map((e) => Career.fromJson(e)).toList();
    _cache = list;
    return list;
  }
}
