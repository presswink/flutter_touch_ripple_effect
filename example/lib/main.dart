import 'package:material_ui/material_ui.dart';
import 'package:touch_ripple_effect/touch_ripple_effect.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Touch Ripple Effect Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const ExampleHomePage(),
    );
  }
}

class ExampleHomePage extends StatefulWidget {
  const ExampleHomePage({super.key});

  @override
  State<ExampleHomePage> createState() => _ExampleHomePageState();
}

class _ExampleHomePageState extends State<ExampleHomePage> {
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(12);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Touch Ripple Effect'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'TouchRippleEffect Examples',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 1. Basic Tap Ripple Button with Hover Effect
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: borderRadius),
              clipBehavior: Clip.antiAlias,
              child: TouchRippleEffect(
                borderRadius: borderRadius,
                rippleColor: Colors.white.withAlpha(128),
                hoverColor: Colors.white.withAlpha(40),
                onTap: () => _showMessage('Tapped basic ripple button!'),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: borderRadius,
                  ),
                  child: const Text(
                    'Tap Me (Ripple Effect)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 2. Long Press Ripple Button
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: borderRadius),
              clipBehavior: Clip.antiAlias,
              child: TouchRippleEffect(
                borderRadius: borderRadius,
                rippleColor: Colors.amber.withAlpha(150),
                hoverColor: Colors.amber.withAlpha(50),
                onLongPress: () => _showMessage('Long pressed button!'),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: borderRadius,
                  ),
                  child: const Text(
                    'Long Press Me',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 3. Button with Shadow and Custom Ripple Duration
            TouchRippleEffect(
              borderRadius: borderRadius,
              rippleColor: Colors.tealAccent.withAlpha(150),
              hoverColor: Colors.tealAccent.withAlpha(60),
              rippleDuration: const Duration(milliseconds: 500),
              shadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
              onTap: () => _showMessage('Custom duration & shadow tapped!'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: borderRadius,
                ),
                child: const Text(
                  'Custom Ripple & Shadow',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 4. Circular Icon Ripple Button
            Center(
              child: TouchRippleEffect(
                borderRadius: BorderRadius.circular(30),
                rippleColor: Colors.pinkAccent.withAlpha(128),
                hoverColor: Colors.pink.withAlpha(40),
                onTap: () => _showMessage('Search icon clicked!'),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.pink.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.search,
                    color: Colors.pink,
                    size: 28,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'TouchFeedback Examples',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // 5. Basic TouchFeedback Widget with Hover
            TouchFeedback(
              borderRadius: borderRadius,
              rippleColor: Colors.orange.withAlpha(100),
              hoverColor: Colors.black12,
              onTap: () => _showMessage('Hit me button pressed!'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: borderRadius,
                ),
                child: const Text(
                  'Hit Me! (Touch Feedback)',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 6. Custom Feedback Duration
            TouchFeedback(
              borderRadius: borderRadius,
              rippleColor: Colors.lightBlue.withAlpha(128),
              hoverColor: Colors.white.withAlpha(50),
              feedbackDuration: const Duration(milliseconds: 400),
              onTap: () => _showMessage('Fast feedback pressed!'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.lightBlueAccent,
                  borderRadius: borderRadius,
                ),
                child: const Text(
                  'Custom Feedback Duration',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
