import 'package:training_app/features/task/data/models/task_model.dart';

abstract class TaskDatasource {
  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  });
  Future<List<TaskModel>> getAllTasks();
}