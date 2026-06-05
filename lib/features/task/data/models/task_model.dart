import 'package:training_app/features/task/domain/entities/task_entity.dart';

class TaskModel extends Task {
  TaskModel({
    required super.title,
    required super.tag,
    required super.createdAt,
    required super.id,
  });

  Map<String, dynamic> toMap() {
    return {"id": id, "title": title, "tag": tag, "createdAt": createdAt};
  }

  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      title: map["title"] as String,
      tag: map["tag"] as String,
      createdAt: DateTime.parse(map["cratedAt"] as String),
      id: int.parse(map["id"] as String),
    );
  }
}
