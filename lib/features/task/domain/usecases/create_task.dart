import 'package:training_app/core/usecases/task_usecase.dart';
import 'package:training_app/features/task/domain/repositories/task_repository.dart';

class CreateTask implements TaskUsecaseWithParams<void, CreateTaskParams> {
  CreateTask({required this.repository});

  final TaskRepository repository;

  @override
  Future<void> call(CreateTaskParams params) async {
    return await repository.createTask(
      title: params.title,
      tag: params.tag,
      createdAt: params.createdAt,
    );
  }
}

class CreateTaskParams {
  CreateTaskParams({
    required this.title,
    required this.tag,
    required this.createdAt,
  });

  final String title;
  final String tag;
  final DateTime createdAt;
}
