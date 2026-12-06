import 'package:material_ui/material_ui.dart';
import 'package:states/core/models/todo.dart';

/// Renders a list of todos. Stateless: the caller owns the todos and the
/// callbacks, which is the only thing that differs between approaches.
class TodoList extends StatelessWidget {
  const TodoList({
    required this.todos,
    required this.onToggle,
    required this.onDelete,
    super.key,
  });

  final List<Todo> todos;
  final void Function(String id) onToggle;
  final void Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    if (todos.isEmpty) return const _EmptyState();

    final done = todos.where((t) => t.done).length;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: _ProgressSummary(done: done, total: todos.length),
        ),
        SliverPadding(
          padding: const .fromLTRB(8, 0, 8, 8),
          sliver: SliverList.builder(
            itemCount: todos.length,
            itemBuilder: (context, i) => _TodoTile(
              todo: todos[i],
              onToggle: onToggle,
              onDelete: onDelete,
            ),
          ),
        ),
      ],
    );
  }
}

class _TodoTile extends StatelessWidget {
  const _TodoTile({
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  final Todo todo;
  final void Function(String id) onToggle;
  final void Function(String id) onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final baseStyle = theme.textTheme.bodyLarge!;

    return Dismissible(
      key: ValueKey(todo.id),
      direction: .endToStart,
      onDismissed: (_) => onDelete(todo.id),
      background: Container(
        alignment: .centerRight,
        padding: const .symmetric(horizontal: 24),
        decoration: BoxDecoration(
          color: scheme.errorContainer,
          borderRadius: .circular(16),
        ),
        child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
      ),
      child: CheckboxListTile(
        value: todo.done,
        onChanged: (_) => onToggle(todo.id),
        controlAffinity: .leading,
        title: AnimatedDefaultTextStyle(
          duration: Durations.medium2,
          curve: Easing.standard,
          style: todo.done
              ? baseStyle.copyWith(
                  color: scheme.onSurfaceVariant,
                  decoration: TextDecoration.lineThrough,
                )
              : baseStyle.copyWith(color: scheme.onSurface),
          child: Text(todo.text),
        ),
        secondary: IconButton(
          tooltip: 'Delete',
          icon: const Icon(Icons.close_rounded),
          onPressed: () => onDelete(todo.id),
        ),
      ),
    );
  }
}

class _ProgressSummary extends StatelessWidget {
  const _ProgressSummary({required this.done, required this.total});

  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pending = total - done;
    return Padding(
      padding: const .fromLTRB(24, 12, 24, 8),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 8,
        children: [
          Text(
            '$pending pending · $done done',
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          TweenAnimationBuilder<double>(
            tween: Tween(end: done / total),
            duration: Durations.medium4,
            curve: Easing.emphasizedDecelerate,
            builder: (context, value, _) =>
                LinearProgressIndicator(value: value),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const .all(32),
        child: Column(
          mainAxisSize: .min,
          spacing: 12,
          children: [
            Icon(Icons.task_alt_rounded, size: 56, color: scheme.primary),
            Text('All caught up', style: theme.textTheme.titleLarge),
            Text(
              'No tasks yet. Add one below.',
              textAlign: .center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Text field + add button. Owns only its focus, never the todos.
class TodoInputBar extends StatefulWidget {
  const TodoInputBar({
    required this.controller,
    required this.onSubmit,
    super.key,
  });

  final TextEditingController controller;
  final VoidCallback onSubmit;

  @override
  State<TodoInputBar> createState() => _TodoInputBarState();
}

class _TodoInputBarState extends State<TodoInputBar> {
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    widget.onSubmit();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const .fromLTRB(16, 8, 16, 16),
        child: Row(
          spacing: 8,
          children: [
            Expanded(
              child: TextField(
                focusNode: _focusNode,
                controller: widget.controller,
                onSubmitted: (_) => _handleSubmit(),
                textCapitalization: .sentences,
                textInputAction: .done,
                decoration: const InputDecoration(
                  hintText: 'New task…',
                  prefixIcon: Icon(Icons.add_task_rounded),
                ),
              ),
            ),
            IconButton.filled(
              tooltip: 'Add',
              iconSize: 28,
              padding: const .all(14),
              onPressed: _handleSubmit,
              icon: const Icon(Icons.arrow_upward_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
