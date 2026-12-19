import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:touch_ripple_effect/touch_ripple_effect.dart';

void main() {
  testWidgets('testing TouchRippleEffect widget rendering and tap', (tester) async {
    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TouchRippleEffect(
            rippleColor: Colors.yellow,
            onTap: () {
              tapped = true;
            },
            child: const SizedBox(
              width: 400,
              height: 400,
              child: Icon(Icons.add),
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump(const Duration(milliseconds: 350));

    expect(tapped, isTrue);
  });

  testWidgets('testing TouchRippleEffect ripple clears after tap completion', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TouchRippleEffect(
            rippleColor: Colors.purple,
            rippleDuration: const Duration(milliseconds: 200),
            onTap: () {},
            child: const SizedBox(width: 100, height: 100, child: Text('Clear Test')),
          ),
        ),
      ),
    );

    final finder = find.byType(CustomPaint);

    // Tap down starts animation
    await tester.tap(find.text('Clear Test'));
    await tester.pump(const Duration(milliseconds: 50));

    expect(
      tester.widgetList<CustomPaint>(finder).where((cp) => cp.painter is RipplePainter),
      isNotEmpty,
    );

    // Pump until all futures and animations settle completely
    await tester.pumpAndSettle();

    // CustomPaint for RipplePainter should now be completely cleared
    final customPaints = tester.widgetList<CustomPaint>(finder);
    final ripplePainters = customPaints.where((cp) => cp.painter is RipplePainter);
    expect(ripplePainters, isEmpty);
  });

  testWidgets('testing TouchRippleEffect mouse cursor and hover enter/exit', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TouchRippleEffect(
            rippleColor: Colors.blue,
            hoverColor: Colors.red.withAlpha(50),
            onTap: () {},
            child: const Text('Web Button'),
          ),
        ),
      ),
    );

    final mouseRegionFinder = find.descendant(
      of: find.byType(TouchRippleEffect),
      matching: find.byType(MouseRegion),
    );
    expect(mouseRegionFinder, findsOneWidget);

    final MouseRegion mouseRegion = tester.widget(mouseRegionFinder);
    expect(mouseRegion.cursor, SystemMouseCursors.click);

    // Simulate pointer hover enter
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    await gesture.moveTo(tester.getCenter(find.text('Web Button')));
    await tester.pumpAndSettle();

    // Move mouse away
    await gesture.moveTo(const Offset(1000, 1000));
    await tester.pumpAndSettle();
    await gesture.removePointer();
  });

  testWidgets('testing TouchFeedback widget rendering and tap', (tester) async {
    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TouchFeedback(
            rippleColor: Colors.blue,
            onTap: () {
              tapped = true;
            },
            child: const SizedBox(
              width: 400,
              height: 400,
              child: Icon(Icons.remove),
            ),
          ),
        ),
      ),
    );

    expect(find.byIcon(Icons.remove), findsOneWidget);

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump(const Duration(milliseconds: 250));

    expect(tapped, isTrue);
  });

  testWidgets('testing TouchFeedback mouse cursor and hover enter/exit', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TouchFeedback(
            rippleColor: Colors.green,
            hoverColor: Colors.green.withAlpha(50),
            onTap: () {},
            child: const Text('Feedback Button'),
          ),
        ),
      ),
    );

    final mouseRegionFinder = find.descendant(
      of: find.byType(TouchFeedback),
      matching: find.byType(MouseRegion),
    );
    expect(mouseRegionFinder, findsOneWidget);

    final MouseRegion mouseRegion = tester.widget(mouseRegionFinder);
    expect(mouseRegion.cursor, SystemMouseCursors.click);

    // Simulate pointer hover enter
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    await gesture.moveTo(tester.getCenter(find.text('Feedback Button')));
    await tester.pumpAndSettle();

    // Move mouse away
    await gesture.moveTo(const Offset(1000, 1000));
    await tester.pumpAndSettle();
    await gesture.removePointer();
  });
}
