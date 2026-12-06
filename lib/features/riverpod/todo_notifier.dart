import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:states/core/models/todo_state.dart';

class TodoNotifier extends Notifier<TodoState> {
  @override
  TodoState build() => const TodoState();

  void add(String text) => state = state.added(text);

  void toggle(String id) => state = state.toggled(id);

  void remove(String id) => state = state.removed(id);
}

/// Auto-disposed so the list resets when the page is closed, matching the
/// lifecycle of the other approaches.
final NotifierProvider<TodoNotifier, TodoState> todoNotifierProvider =
    NotifierProvider.autoDispose<TodoNotifier, TodoState>(TodoNotifier.new);
