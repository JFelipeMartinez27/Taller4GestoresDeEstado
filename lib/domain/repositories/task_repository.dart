import '../entities/task.dart';

abstract class TaskRepository {
  Future<bool> hasConnection();
  Future<List<Task>> getTasks({bool? completed});
  Future<Task?> getTaskById(String id);
  Future<Task> createTask(String title);
  Future<Task> updateTask(Task task);
  Future<void> deleteTask(String id);
  Future<void> syncPendingOperations();
}
