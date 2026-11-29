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
      home: Scaffold(
        appBar: AppBar(title: const Text('Touch Ripple Effect Example')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TouchRippleEffect example with hover animation
              TouchRippleEffect(
                borderRadius: BorderRadius.circular(8),
                rippleColor: Colors.white60,
                hoverColor: Colors.white24,
                onTap: () {
                  debugPrint("Tapped!");
                },
                child: Container(
                  width: 150,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Touch Ripple",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // TouchFeedback example with hover animation
              TouchFeedback(
                borderRadius: BorderRadius.circular(8),
                rippleColor: Colors.blue.shade200,
                hoverColor: Colors.blue.shade100.withAlpha(100),
                onTap: () {
                  debugPrint("Feedback tapped!");
                },
                child: Container(
                  width: 150,
                  height: 50,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    "Touch Feedback",
                    style: TextStyle(color: Colors.black, fontSize: 16),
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
