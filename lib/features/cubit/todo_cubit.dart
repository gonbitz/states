import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:states/core/models/todo_state.dart';

class TodoCubit extends Cubit<TodoState> {
  TodoCubit() : super(const TodoState());

  void add(String text) => emit(state.added(text));

  void toggle(String id) => emit(state.toggled(id));

  void remove(String id) => emit(state.removed(id));
}
