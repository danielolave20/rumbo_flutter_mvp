class Career {
  final String id;
  final String area;
  final String title;
  final String route; // 'tecnica' | 'profesional'
  final String duration;
  final String saturation; // 'baja' | 'media' | 'alta'
  final String desc;
  final List<String> areas;
  final List<String> outs;
  final String path;

  Career({
    required this.id,
    required this.area,
    required this.title,
    required this.route,
    required this.duration,
    required this.saturation,
    required this.desc,
    required this.areas,
    required this.outs,
    required this.path,
  });

  factory Career.fromJson(Map<String, dynamic> j) => Career(
    id: j['id'], area: j['area'], title: j['title'], route: j['route'],
    duration: j['duration'], saturation: j['saturation'], desc: j['desc'],
    areas: (j['areas'] as List).cast<String>(),
    outs: (j['outs'] as List).cast<String>(),
    path: j['path'],
  );
}
