import 'package:signals_flutter/signals_flutter.dart';
import 'package:states/core/models/todo_state.dart';

class TodoSignalsController {
  final Signal<TodoState> state = signal(const TodoState());

  void add(String text) => state.value = state.value.added(text);

  void toggle(String id) => state.value = state.value.toggled(id);

  void remove(String id) => state.value = state.value.removed(id);

  void dispose() => state.dispose();
}
