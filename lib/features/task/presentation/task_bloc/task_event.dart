part of 'task_bloc.dart';

@freezed
abstract class TaskEvent with _$TaskEvent {
  const factory TaskEvent.loadTasks() = LoadTasks;
  const factory TaskEvent.loadTasksByDate(String date) = LoadTasksByDate;
  const factory TaskEvent.addTask(TaskModel task) = AddTask;
  const factory TaskEvent.updateTask(TaskModel task) = UpdateTask;
  const factory TaskEvent.deleteTask(int id) = DeleteTask;
}
