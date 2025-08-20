import 'package:flutter_riverpod/flutter_riverpod.dart';

class TestStage {
  final String key;
  final List<String> options;
  const TestStage(this.key, this.options);
}

final stages = [
  TestStage('intereses', ['Salud','TIC','Gestión','Educación','Construcción','Industria','Arte','Servicios','Medioambiente','Seguridad']),
  TestStage('aprendizaje', ['Leer','Videos','Audios','Proyectos']),
  TestStage('habitos', ['Tengo poco tiempo','Soy constante','Me cuesta mantenerme','Puedo estudiar 10+ hrs/sem']),
  TestStage('duracion', ['≤ 2 años','3–4 años','5+ años']),
  TestStage('modalidad', ['Presencial','Online','Mixta']),
];

class TestAnswers {
  final Map<String, List<String>> map;
  final int index;
  const TestAnswers({this.map = const {}, this.index = 0});

  TestAnswers copyWith({Map<String, List<String>>? map, int? index}) =>
      TestAnswers(map: map ?? this.map, index: index ?? this.index);
}

final testProvider = StateNotifierProvider<TestNotifier, TestAnswers>((ref) => TestNotifier());

class TestNotifier extends StateNotifier<TestAnswers> {
  TestNotifier(): super(const TestAnswers());

  void toggle(String key, String value) {
    final current = Map<String, List<String>>.from(state.map);
    final list = List<String>.from(current[key] ?? []);
    if (list.contains(value)) {
      list.remove(value);
    } else {
      list.add(value);
    }
    current[key] = list;
    state = state.copyWith(map: current);
  }

  void next() {
    if (state.index < stages.length) {
      state = state.copyWith(index: state.index + 1);
    }
  }

  void prev() {
    if (state.index > 0) {
      state = state.copyWith(index: state.index - 1);
    }
  }

  void reset() {
    state = const TestAnswers();
  }
}
