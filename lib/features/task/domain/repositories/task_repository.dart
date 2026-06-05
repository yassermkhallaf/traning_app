import 'package:training_app/features/task/domain/entities/task_entity.dart';

abstract class TaskRepository {
  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  });
  Future<List<Task>> getAllTasks();
}
