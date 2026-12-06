import 'package:material_ui/material_ui.dart';
import 'package:states/core/models/todo_state.dart';
import 'package:states/core/widgets/approach_scaffold.dart';
import 'package:states/core/widgets/todo_widgets.dart';
import 'package:states/features/value_notifier/todo_value_notifier.dart';

class ValueNotifierPage extends StatefulWidget {
  const ValueNotifierPage({super.key});

  @override
  State<ValueNotifierPage> createState() => _ValueNotifierPageState();
}

class _ValueNotifierPageState extends State<ValueNotifierPage> {
  final _notifier = TodoValueNotifier();
  final _textController = TextEditingController();

  @override
  void dispose() {
    _notifier.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    _notifier.add(text);
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return ApproachScaffold(
      approach: .valueNotifier,
      list: ValueListenableBuilder<TodoState>(
        valueListenable: _notifier,
        builder: (context, state, _) => TodoList(
          todos: state.todos,
          onToggle: _notifier.toggle,
          onDelete: _notifier.remove,
        ),
      ),
      input: TodoInputBar(controller: _textController, onSubmit: _submit),
    );
  }
}
