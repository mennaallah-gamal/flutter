import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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

  int cups = 0;

  String getStatus() {
    if (cups == 0) {
      return "Start your first cup!";
    } else if (cups < 3) {
      return "Keep going";
    } else if (cups < 5) {
      return "Almost there!";
    } else {
      return "Daily Goal Reached!";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Water Tracker"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Daily Goal: 5 Cups",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Container(
              width: 250,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: cups == 5
                    ? Colors.green.shade100
                    : Colors.blue.shade100,

                borderRadius: BorderRadius.circular(20),

                border: Border.all(
                  color: cups == 5 ? Colors.green : Colors.blue,
                  width: 3,
                ),
              ),

              child: Column(
                children: [

                  Text(
                    "$cups / 5",
                    style: const TextStyle(
                      fontSize: 45,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    getStatus(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (cups < 5) {
                    cups++;
                  }
                });
              },
              child: const Text("+1 Cup"),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (cups > 0) {
                    cups--;
                  }
                });
              },
              child: const Text("-1 Cup"),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  cups = 0;
                });
              },
              child: const Text("Reset Counter"),
            ),
          ],
        ),
      ),
    );
  }
}
