import 'package:flutter/foundation.dart';
import 'package:states/core/models/todo_state.dart';

class TodoValueNotifier extends ValueNotifier<TodoState> {
  TodoValueNotifier() : super(const TodoState());

  void add(String text) => value = value.added(text);

  void toggle(String id) => value = value.toggled(id);

  void remove(String id) => value = value.removed(id);
}
