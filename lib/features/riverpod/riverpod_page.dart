import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:states/core/widgets/approach_scaffold.dart';
import 'package:states/core/widgets/todo_widgets.dart';
import 'package:states/features/riverpod/todo_notifier.dart';

class RiverpodPage extends ConsumerStatefulWidget {
  const RiverpodPage({super.key});

  @override
  ConsumerState<RiverpodPage> createState() => _RiverpodPageState();
}

class _RiverpodPageState extends ConsumerState<RiverpodPage> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    ref.read(todoNotifierProvider.notifier).add(text);
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(todoNotifierProvider);
    final notifier = ref.read(todoNotifierProvider.notifier);
    return ApproachScaffold(
      approach: .riverpod,
      list: TodoList(
        todos: state.todos,
        onToggle: notifier.toggle,
        onDelete: notifier.remove,
      ),
      input: TodoInputBar(controller: _textController, onSubmit: _submit),
    );
  }
}
