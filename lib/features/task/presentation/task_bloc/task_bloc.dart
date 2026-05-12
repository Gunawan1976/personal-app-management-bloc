import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../core/database/models/task_model.dart';
import '../../../../core/calendar/calendar_service.dart';

part 'task_event.dart';
part 'task_state.dart';
part 'task_bloc.freezed.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  final CalendarService _calendarService = CalendarService();

  TaskBloc() : super(const TaskState.initial()) {
    on<LoadTasks>(_onLoadTasks);
    on<LoadTasksByDate>(_onLoadTasksByDate);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(const TaskState.loading());
    try {
      final tasks = await _databaseHelper.getTasks();
      emit(TaskState.loaded(tasks));
    } catch (e) {
      emit(TaskState.error('Failed to load tasks: $e'));
    }
  }

  Future<void> _onLoadTasksByDate(LoadTasksByDate event, Emitter<TaskState> emit) async {
    emit(const TaskState.loading());
    try {
      final tasks = await _databaseHelper.getTasksByDate(event.date);
      emit(TaskState.loaded(tasks));
    } catch (e) {
      emit(TaskState.error('Failed to load tasks by date: $e'));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TaskState> emit) async {
    emit(const TaskState.loading());
    try {
      final eventId = await _calendarService.addOrUpdateTaskToCalendar(event.task);
      final taskToSave = event.task.copyWith(calendarEventId: eventId);
      await _databaseHelper.insertTask(taskToSave);
      add(const TaskEvent.loadTasks()); // Refresh all tasks
    } catch (e) {
      emit(TaskState.error('Failed to add task: $e'));
    }
  }

  Future<void> _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) async {
    emit(const TaskState.loading());
    try {
      final eventId = await _calendarService.addOrUpdateTaskToCalendar(event.task);
      final taskToSave = event.task.copyWith(calendarEventId: eventId ?? event.task.calendarEventId);
      await _databaseHelper.updateTask(taskToSave);
      add(const TaskEvent.loadTasks());
    } catch (e) {
      emit(TaskState.error('Failed to update task: $e'));
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) async {
    emit(const TaskState.loading());
    try {
      final taskToDelete = await _databaseHelper.getTask(event.id);
      if (taskToDelete?.calendarEventId != null) {
        await _calendarService.deleteTaskFromCalendar(taskToDelete!.calendarEventId);
      }
      await _databaseHelper.deleteTask(event.id);
      add(const TaskEvent.loadTasks());
    } catch (e) {
      emit(TaskState.error('Failed to delete task: $e'));
    }
  }
}
