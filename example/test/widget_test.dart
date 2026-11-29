import 'package:flutter_test/flutter_test.dart';
import 'package:touch_ripple_effect_example/main.dart';

void main() {
  testWidgets('Example app loads and displays ripple buttons', (WidgetTester tester) async {
    // Build example app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify title and example widgets are rendered.
    expect(find.text('Touch Ripple Effect'), findsOneWidget);
    expect(find.text('Tap Me (Ripple Effect)'), findsOneWidget);
    expect(find.text('Hit Me! (Touch Feedback)'), findsOneWidget);
  });
}
