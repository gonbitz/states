import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:states/core/models/todo_state.dart';
import 'package:states/core/widgets/approach_scaffold.dart';
import 'package:states/core/widgets/todo_widgets.dart';
import 'package:states/features/cubit/todo_cubit.dart';

class CubitPage extends StatelessWidget {
  const CubitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TodoCubit(),
      child: const _CubitPageContent(),
    );
  }
}

class _CubitPageContent extends StatefulWidget {
  const _CubitPageContent();

  @override
  State<_CubitPageContent> createState() => _CubitPageContentState();
}

class _CubitPageContentState extends State<_CubitPageContent> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    context.read<TodoCubit>().add(text);
    _textController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TodoCubit>();
    return ApproachScaffold(
      approach: .cubit,
      list: BlocBuilder<TodoCubit, TodoState>(
        builder: (context, state) => TodoList(
          todos: state.todos,
          onToggle: cubit.toggle,
          onDelete: cubit.remove,
        ),
      ),
      input: TodoInputBar(controller: _textController, onSubmit: _submit),
    );
  }
}
