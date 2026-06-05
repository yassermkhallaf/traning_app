import 'package:training_app/features/task/data/datasources/task_datasource.dart';

import 'package:training_app/features/task/domain/entities/task_entity.dart';
import 'package:training_app/features/task/domain/repositories/task_repository.dart';

class TaskRepositoryImp implements TaskRepository {
  TaskRepositoryImp(this.datasource);

  final TaskDatasource datasource;

  @override
  Future<void> createTask({
    required String title,
    required String tag,
    required DateTime createdAt,
  }) async {
    return await datasource.createTask(
      title: title,
      tag: tag,
      createdAt: createdAt,
    );
  }

  @override
  Future<List<Task>> getAllTasks() async {
    return await datasource.getAllTasks();
  }
}
