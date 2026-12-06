import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:states/core/models/todo_state.dart';
import 'package:states/core/widgets/approach_scaffold.dart';
import 'package:states/core/widgets/todo_widgets.dart';
import 'package:states/features/rxdart/todo_rx_controller.dart';

class RxDartPage extends StatefulWidget {
  const RxDartPage({super.key});

  @override
  State<RxDartPage> createState() => _RxDartPageState();
}

class _RxDartPageState extends State<RxDartPage> {
  final _controller = TodoRxController();
  final _textController = TextEditingController();

  @override
  void dispose() {
    unawaited(_controller.dispose());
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
      approach: .rxDart,
      list: StreamBuilder<TodoState>(
        stream: _controller.stream,
        initialData: _controller.stream.value,
        builder: (context, snapshot) => TodoList(
          todos: snapshot.data?.todos ?? const [],
          onToggle: _controller.toggle,
          onDelete: _controller.remove,
        ),
      ),
      input: TodoInputBar(controller: _textController, onSubmit: _submit),
    );
  }
}
