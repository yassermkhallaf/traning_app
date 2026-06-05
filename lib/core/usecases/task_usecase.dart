abstract class TaskUsecase<T> {
Future<T> call();
}
abstract class TaskUsecaseWithParams<T,Params> {
  Future<T> call(Params params);
}