import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/career.dart';
import '../models/recommendation.dart';
import '../repositories/career_repository.dart';

final repoProvider = Provider((ref) => CareerRepository());
final recoProvider = StateNotifierProvider<RecoNotifier, AsyncValue<Recommendation?>>((ref) => RecoNotifier(ref.read));

class RecoNotifier extends StateNotifier<AsyncValue<Recommendation?>> {
  final Reader read;
  RecoNotifier(this.read) : super(const AsyncValue.data(null));

  Future<void> compute(Map<String, List<String>> answers) async {
    state = const AsyncValue.loading();
    try {
      final careers = await read(repoProvider).loadAll();
      final lowTime = (answers['habitos'] ?? []).contains('Tengo poco tiempo') || (answers['duracion'] ?? []).contains('≤ 2 años');
      final constant = (answers['habitos'] ?? []).contains('Soy constante') || (answers['habitos'] ?? []).contains('Puedo estudiar 10+ hrs/sem');
      final route = (lowTime && !constant) ? 'tecnica' : 'profesional';
      final interestAreas = answers['intereses'] ?? [];

      final filtered = careers.where((c) {
        final areaMatch = interestAreas.isEmpty ? true : interestAreas.contains(c.area);
        final routeMatch = c.route == route;
        return areaMatch && routeMatch;
      }).take(7).toList();

      state = AsyncValue.data(Recommendation(route: route, careers: filtered.isEmpty ? careers.take(4).toList() : filtered));
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
