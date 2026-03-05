// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:pokedex66/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('HomePage shows Pokédex title', (WidgetTester tester) async {
    // Build our app and trigger a frame wrapped with ProviderScope.
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // Allow frames and advance virtual time to let splash/onboarding flow finish.
    await tester.pump();
    // Advance enough time for splash (2s) + small margins.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Verify that the home page contains the Pokédex title.
    expect(find.text('Pokédex'), findsOneWidget);
  });
}
