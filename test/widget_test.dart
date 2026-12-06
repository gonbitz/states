import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:states/core/approach.dart';
import 'package:states/main.dart';

void main() {
  testWidgets('home lists every approach', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: StatesApp()));

    expect(find.text('State management'), findsWidgets);
    for (final approach in Approach.values) {
      await tester.scrollUntilVisible(find.text(approach.title), 100);
      expect(find.text(approach.title), findsOneWidget);
    }
  });

  for (final approach in Approach.values) {
    testWidgets('${approach.title}: add, complete and delete a todo', (
      tester,
    ) async {
      await tester.pumpWidget(const ProviderScope(child: StatesApp()));

      await tester.scrollUntilVisible(find.text(approach.title), 100);
      await tester.ensureVisible(find.text(approach.title));
      await tester.pumpAndSettle();
      await tester.tap(find.text(approach.title));
      await tester.pumpAndSettle();

      expect(find.text(approach.mechanism), findsOneWidget);
      expect(find.text('All caught up'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Buy bread');
      await tester.tap(find.byTooltip('Add'));
      await tester.pumpAndSettle();

      expect(find.text('Buy bread'), findsOneWidget);
      expect(find.text('1 pending · 0 done'), findsOneWidget);

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();
      expect(find.text('0 pending · 1 done'), findsOneWidget);

      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      expect(find.text('Buy bread'), findsNothing);
      expect(find.text('All caught up'), findsOneWidget);

      // Swipe to delete must remove the item synchronously enough for
      // Dismissible, whatever the approach's notification timing.
      await tester.enterText(find.byType(TextField), 'Do laundry');
      await tester.tap(find.byTooltip('Add'));
      await tester.pumpAndSettle();
      await tester.drag(find.text('Do laundry'), const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.text('Do laundry'), findsNothing);
      expect(find.text('All caught up'), findsOneWidget);
    });
  }
}
