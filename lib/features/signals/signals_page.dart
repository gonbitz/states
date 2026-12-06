import 'package:material_ui/material_ui.dart';
import 'package:signals_flutter/signals_flutter.dart';
import 'package:states/core/widgets/approach_scaffold.dart';
import 'package:states/core/widgets/todo_widgets.dart';
import 'package:states/features/signals/todo_signals_controller.dart';

class SignalsPage extends StatefulWidget {
  const SignalsPage({super.key});

  @override
  State<SignalsPage> createState() => _SignalsPageState();
}

class _SignalsPageState extends State<SignalsPage> {
  final _controller = TodoSignalsController();
  final _textController = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    _controller.add(text);
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return ApproachScaffold(
      approach: .signals,
      list: SignalBuilder(
        builder: (context) => TodoList(
          todos: _controller.state.value.todos,
          onToggle: _controller.toggle,
          onDelete: _controller.remove,
        ),
      ),
      input: TodoInputBar(controller: _textController, onSubmit: _submit),
    );
  }
}
