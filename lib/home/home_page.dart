import 'package:material_ui/material_ui.dart';
import 'package:states/core/approach.dart';
import 'package:states/core/theme/app_theme.dart';
import 'package:states/features/change_notifier/change_notifier_page.dart';
import 'package:states/features/cubit/cubit_page.dart';
import 'package:states/features/riverpod/riverpod_page.dart';
import 'package:states/features/rxdart/rxdart_page.dart';
import 'package:states/features/set_state/set_state_page.dart';
import 'package:states/features/signals/signals_page.dart';
import 'package:states/features/value_notifier/value_notifier_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar.large(title: Text('State management')),
          SliverToBoxAdapter(
            child: Padding(
              padding: const .fromLTRB(16, 0, 16, 16),
              child: Text(
                'The same todo app built 7 ways. '
                'The UI is identical: only the state wiring changes.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const .fromLTRB(16, 0, 16, 32),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final columns = (constraints.crossAxisExtent / 340)
                    .floor()
                    .clamp(1, 3);
                final rows = (Approach.values.length / columns).ceil();
                return SliverList.separated(
                  itemCount: rows,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, row) => IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: .stretch,
                      spacing: 12,
                      children: [
                        for (var col = 0; col < columns; col++)
                          Expanded(
                            child: switch (row * columns + col) {
                              final i when i < Approach.values.length =>
                                _ApproachCard(
                                  approach: Approach.values[i],
                                  number: i + 1,
                                ),
                              _ => const SizedBox.shrink(),
                            },
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Widget _pageFor(Approach approach) => switch (approach) {
  .setState => const SetStatePage(),
  .valueNotifier => const ValueNotifierPage(),
  .changeNotifier => const ChangeNotifierPage(),
  .rxDart => const RxDartPage(),
  .cubit => const CubitPage(),
  .riverpod => const RiverpodPage(),
  .signals => const SignalsPage(),
};

class _ApproachCard extends StatelessWidget {
  const _ApproachCard({required this.approach, required this.number});

  final Approach approach;
  final int number;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final theme = AppTheme.of(approach.seed, brightness);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;

    return Card.filled(
      color: scheme.surfaceContainerHigh,
      child: InkWell(
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute<void>(builder: (_) => _pageFor(approach))),
        child: Padding(
          padding: const .all(16),
          child: Row(
            crossAxisAlignment: .start,
            spacing: 16,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: .circular(16),
                ),
                child: Icon(
                  approach.icon,
                  color: scheme.onPrimaryContainer,
                  size: 28,
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 4,
                  children: [
                    Text(
                      '$number'.padLeft(2, '0'),
                      style: text.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: .w700,
                      ),
                    ),
                    Text(
                      approach.title,
                      style: text.titleMedium?.copyWith(fontWeight: .w600),
                    ),
                    Text(
                      approach.tagline,
                      maxLines: 2,
                      overflow: .ellipsis,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      approach.api,
                      style: text.labelMedium?.copyWith(
                        color: scheme.primary,
                        fontFamily: 'monospace',
                        fontFamilyFallback: const [
                          'SF Mono',
                          'Menlo',
                          'Consolas',
                          'monospace',
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
