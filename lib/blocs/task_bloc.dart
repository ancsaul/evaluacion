import 'package:flutter_bloc/flutter_bloc.dart';


abstract class TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final String task;
  AddTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final int index;
  DeleteTaskEvent(this.index);
}

class TaskState {
  final List<String> tasks;
  TaskState({required this.tasks});

  TaskState copyWith({List<String>? tasks}) {
    return TaskState(tasks: tasks ?? this.tasks);
  }
}

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskState(tasks: [])) {
    on<AddTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..add(event.task);
      emit(state.copyWith(tasks: updatedTasks));
    });

    on<DeleteTaskEvent>((event, emit) {
      final updatedTasks = List<String>.from(state.tasks)..removeAt(event.index);
      emit(state.copyWith(tasks: updatedTasks));
    });
  }
}
