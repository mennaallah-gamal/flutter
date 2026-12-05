import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const WaterTrackerApp());
}

class WaterTrackerApp extends StatelessWidget {
  const WaterTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WaterTracker(),
    );
  }
}

class WaterTracker extends StatefulWidget {
  const WaterTracker({super.key});

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker> {
  static const int dailyGoal = 5;
  int cupsCount = 0;

  bool get isGoalReached => cupsCount >= dailyGoal;

  String get statusMessage {
    if (cupsCount == 0) return "Start your first cup!";
    if (cupsCount < 3) return "Keep going";
    if (cupsCount < dailyGoal) return "Almost there!";
    return "Daily Goal Reached!";
  }

  @override
  Widget build(BuildContext context) {
    final accent = isGoalReached ? Colors.green : Colors.blue;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Water Tracker"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Daily Goal: $dailyGoal Cups",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 250,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: accent.shade100,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: accent, width: 3),
                ),
                child: Column(
                  children: [
                    Text(
                      "$cupsCount / $dailyGoal",
                      style: const TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      statusMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: cupsCount > 0
                        ? () => setState(() => cupsCount--)
                        : null,
                    child: const Text("-1 Cup"),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: cupsCount < dailyGoal
                        ? () => setState(() => cupsCount++)
                        : null,
                    child: const Text("+1 Cup"),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => setState(() => cupsCount = 0),
                child: const Text("Reset Counter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
