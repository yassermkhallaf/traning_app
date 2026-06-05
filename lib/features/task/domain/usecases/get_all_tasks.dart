import 'package:training_app/core/usecases/task_usecase.dart';

import 'package:training_app/features/task/domain/repositories/task_repository.dart';

class GetAllTasks extends TaskUsecase {
  GetAllTasks({required this.repository});
  final TaskRepository repository;
  @override
  Future<dynamic> call() async {
    return await repository.getAllTasks();
  }
}
