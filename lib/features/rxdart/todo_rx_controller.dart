import 'package:rxdart/rxdart.dart';
import 'package:states/core/models/todo_state.dart';

class TodoRxController {
  final _subject = BehaviorSubject<TodoState>.seeded(const TodoState());

  /// A [ValueStream] always holds the latest value, so the UI can render it
  /// synchronously before the first event arrives.
  ValueStream<TodoState> get stream => _subject.stream;

  void add(String text) => _subject.add(_subject.value.added(text));

  void toggle(String id) => _subject.add(_subject.value.toggled(id));

  void remove(String id) => _subject.add(_subject.value.removed(id));

  Future<void> dispose() => _subject.close();
}
