import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:states/core/models/todo.dart';

/// Immutable todo list shared by the approaches that replace their state
/// instead of mutating it (ValueNotifier, RxDart, Cubit, Riverpod, Signals).
///
/// Every operation returns a new [TodoState], so each approach only differs
/// in *how* it publishes that new value.
@immutable
class TodoState extends Equatable {
  const TodoState({this.todos = const []});

  final List<Todo> todos;

  TodoState added(String text) =>
      TodoState(todos: [...todos, Todo.create(text)]);

  TodoState toggled(String id) => TodoState(
    todos: [
      for (final todo in todos)
        if (todo.id == id) todo.copyWith(done: !todo.done) else todo,
    ],
  );

  TodoState removed(String id) =>
      TodoState(todos: [...todos.where((todo) => todo.id != id)]);

  @override
  List<Object> get props => [todos];
}
