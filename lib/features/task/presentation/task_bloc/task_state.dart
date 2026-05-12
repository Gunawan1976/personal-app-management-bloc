part of 'task_bloc.dart';

@freezed
abstract class TaskState with _$TaskState {
  const factory TaskState.initial() = TaskInitial;
  const factory TaskState.loading() = TaskLoading;
  const factory TaskState.loaded(List<TaskModel> tasks) = TaskLoaded;
  const factory TaskState.error(String message) = TaskError;
}
