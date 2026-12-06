import 'package:material_ui/material_ui.dart';
import 'package:states/core/models/todo.dart';
import 'package:states/core/widgets/approach_scaffold.dart';
import 'package:states/core/widgets/todo_widgets.dart';

class SetStatePage extends StatefulWidget {
  const SetStatePage({super.key});

  @override
  State<SetStatePage> createState() => _SetStatePageState();
}

class _SetStatePageState extends State<SetStatePage> {
  final List<Todo> _todos = [];
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _add(String text) {
    setState(() {
      _todos.add(Todo.create(text));
    });
  }

  void _remove(String id) {
    setState(() => _todos.removeWhere((t) => t.id == id));
  }

  void _toggle(String id) {
    setState(() {
      final index = _todos.indexWhere((t) => t.id == id);
      if (index == -1) return;
      _todos[index] = _todos[index].copyWith(done: !_todos[index].done);
    });
  }

  void _submit() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    _add(text);
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return ApproachScaffold(
      approach: .setState,
      list: TodoList(todos: _todos, onToggle: _toggle, onDelete: _remove),
      input: TodoInputBar(controller: _textController, onSubmit: _submit),
    );
  }
}
