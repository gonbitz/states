import 'package:material_ui/material_ui.dart';

/// Metadata for each state management approach shown in the playground.
///
/// Only the presentation lives here; the state wiring stays in each feature.
enum Approach {
  setState(
    title: 'setState',
    tagline: 'Local widget state, no external manager',
    api: 'setState(() {})',
    mechanism: 'setState(() {}) → the whole widget rebuilds',
    seed: Color(0xFF64748B),
    icon: Icons.edit_note_rounded,
  ),
  valueNotifier(
    title: 'ValueNotifier',
    tagline: 'A single observable value, no packages',
    api: 'ValueListenableBuilder',
    mechanism: 'value = newState → ValueListenableBuilder rebuilds',
    seed: Color(0xFF0D9488),
    icon: Icons.toggle_on_outlined,
  ),
  changeNotifier(
    title: 'ChangeNotifier + Provider',
    tagline: 'Mutable state injected with Provider',
    api: 'context.watch<T>()',
    mechanism: 'notifyListeners() → context.watch rebuilds',
    seed: Color(0xFF2563EB),
    icon: Icons.campaign_outlined,
  ),
  rxDart(
    title: 'RxDart',
    tagline: 'A BehaviorSubject as the source of truth',
    api: 'StreamBuilder',
    mechanism: 'subject.add(newState) → StreamBuilder rebuilds',
    seed: Color(0xFF9333EA),
    icon: Icons.waves_rounded,
  ),
  cubit(
    title: 'Cubit',
    tagline: 'Immutable state with a single emit point',
    api: 'BlocBuilder',
    mechanism: 'emit(newState) → BlocBuilder rebuilds',
    seed: Color(0xFFEA580C),
    icon: Icons.view_in_ar_outlined,
  ),
  riverpod(
    title: 'Riverpod',
    tagline: 'State lives outside the widget tree',
    api: 'ref.watch(provider)',
    mechanism: 'state = newState → ref.watch rebuilds the ConsumerWidget',
    seed: Color(0xFF16A34A),
    icon: Icons.account_tree_outlined,
  ),
  signals(
    title: 'Signals',
    tagline: 'Fine-grained reactivity',
    api: 'SignalBuilder(builder: …)',
    mechanism: 'signal.value = newState → only the SignalBuilder rebuilds',
    seed: Color(0xFFDC2626),
    icon: Icons.bolt_rounded,
  );

  const Approach({
    required this.title,
    required this.tagline,
    required this.api,
    required this.mechanism,
    required this.seed,
    required this.icon,
  });

  final String title;
  final String tagline;
  final String api;
  final String mechanism;
  final Color seed;
  final IconData icon;
}
