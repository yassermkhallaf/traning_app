class Task {
  Task({
    required this.title,
    required this.tag,
    required this.createdAt,
    required this.id,
  });

  final int id;
  final String title;
  final String tag;
  final DateTime createdAt;
}
