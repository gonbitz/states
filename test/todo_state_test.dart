import 'package:flutter_test/flutter_test.dart';
import 'package:states/core/models/todo.dart';
import 'package:states/core/models/todo_state.dart';

void main() {
  group('TodoState', () {
    test('added appends a new pending todo without mutating the original', () {
      const empty = TodoState();
      final next = empty.added('Buy bread');

      expect(empty.todos, isEmpty);
      expect(next.todos.single.text, 'Buy bread');
      expect(next.todos.single.done, isFalse);
    });

    test('toggled flips only the matching todo', () {
      final state = const TodoState().added('A').added('B');
      final first = state.todos.first.id;

      final next = state.toggled(first);

      expect(next.todos.first.done, isTrue);
      expect(next.todos.last.done, isFalse);
      expect(next.toggled(first).todos.first.done, isFalse);
    });

    test('removed drops only the matching todo', () {
      final state = const TodoState().added('A').added('B');

      final next = state.removed(state.todos.first.id);

      expect(next.todos.map((t) => t.text), ['B']);
    });

    test('equal lists are equal states', () {
      const todo = Todo(id: '1', text: 'A');
      expect(const TodoState(todos: [todo]), const TodoState(todos: [todo]));
    });
  });

  test('Todo.create generates unique ids in a tight loop', () {
    final ids = {for (var i = 0; i < 1000; i++) Todo.create('x').id};
    expect(ids, hasLength(1000));
  });
}
