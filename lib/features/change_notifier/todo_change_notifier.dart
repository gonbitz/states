import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:states/core/models/todo.dart';

/// Mutable state on purpose: the list is changed in place and listeners are
/// told explicitly through [notifyListeners].
class TodoChangeNotifier extends ChangeNotifier {
  final List<Todo> _todos = [];

  UnmodifiableListView<Todo> get todos => UnmodifiableListView(_todos);

  void add(String text) {
    _todos.add(Todo.create(text));
    notifyListeners();
  }

  void toggle(String id) {
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index == -1) return;
    _todos[index] = _todos[index].copyWith(done: !_todos[index].done);
    notifyListeners();
  }

  void remove(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  }
}
