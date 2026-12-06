import 'package:material_ui/material_ui.dart';
import 'package:states/core/approach.dart';
import 'package:states/core/theme/app_theme.dart';

/// Shared page chrome for every approach: themed with the approach's color,
/// a banner explaining what triggers a rebuild, the list and the input bar.
///
/// It holds no todo state; each feature page passes in its own wiring.
class ApproachScaffold extends StatelessWidget {
  const ApproachScaffold({
    required this.approach,
    required this.list,
    required this.input,
    super.key,
  });

  final Approach approach;
  final Widget list;
  final Widget input;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Theme(
      data: AppTheme.of(approach.seed, brightness),
      child: Builder(
        builder: (context) {
          final scheme = Theme.of(context).colorScheme;
          return Scaffold(
            appBar: AppBar(
              title: Row(
                spacing: 12,
                children: [
                  Icon(approach.icon, color: scheme.primary),
                  Flexible(child: Text(approach.title)),
                ],
              ),
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  children: [
                    MechanismBanner(label: approach.mechanism),
                    Expanded(child: list),
                    input,
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Explains, in one line, which call triggers a rebuild in this approach.
class MechanismBanner extends StatelessWidget {
  const MechanismBanner({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const .fromLTRB(16, 8, 16, 4),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: .circular(16),
        ),
        child: Padding(
          padding: const .symmetric(horizontal: 16, vertical: 12),
          child: Row(
            spacing: 12,
            children: [
              Icon(
                Icons.sync_rounded,
                size: 20,
                color: scheme.onPrimaryContainer,
              ),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: .w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
