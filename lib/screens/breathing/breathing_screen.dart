import 'dart:async';
import 'package:flutter/material.dart';

class BreathingScreen extends StatefulWidget {
  @override
  _BreathingScreenState createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  bool isRunning = false;
  int totalRounds = 4;
  int currentRound = 0;
  String instruction = "Ready?";
  double circleSize = 150;
  Timer? stepTimer;

  // Box breathing pattern (seconds)
  final List<Map<String, dynamic>> steps = [
    {"text": "Breathe In", "duration": 4, "size": 200},
    {"text": "Hold", "duration": 4, "size": 200},
    {"text": "Breathe Out", "duration": 4, "size": 120},
    {"text": "Hold", "duration": 4, "size": 120},
  ];

  int currentStep = 0;

  void startBreathing() {
    if (isRunning) return;
    setState(() {
      isRunning = true;
      currentRound = 1;
      currentStep = 0;
    });
    runStep();
  }

  void runStep() {
    if (!isRunning) return;

    setState(() {
      instruction = steps[currentStep]["text"];
      circleSize = steps[currentStep]["size"];
    });

    stepTimer = Timer(Duration(seconds: steps[currentStep]["duration"]), () {
      if (!isRunning) return;

      setState(() => currentStep++);

      if (currentStep >= steps.length) {
        currentStep = 0;
        currentRound++;

        if (currentRound > totalRounds) {
          stopBreathing();
          return;
        }
      }

      runStep();
    });
  }

  void stopBreathing() {
    if (!isRunning) return;
    setState(() {
      isRunning = false;
      instruction = "Session Complete!";
      currentRound = 0;
      circleSize = 150;
    });
    stepTimer?.cancel();
  }

  @override
  void dispose() {
    stepTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Breathing Exercise"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                instruction,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              AnimatedContainer(
                duration: Duration(seconds: 2),
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(height: 30),
              if (isRunning)
                Text(
                  "Round $currentRound of $totalRounds",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              SizedBox(height: 40),

              // Rounds selector (when idle)
              if (!isRunning)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Rounds:", style: TextStyle(fontSize: 18)),
                    SizedBox(width: 10),
                    DropdownButton<int>(
                      value: totalRounds,
                      items: [3, 4, 5, 6, 8]
                          .map((val) => DropdownMenuItem(
                                value: val,
                                child: Text("$val"),
                              ))
                          .toList(),
                      onChanged: (val) =>
                          setState(() => totalRounds = val ?? totalRounds),
                    ),
                  ],
                ),
              SizedBox(height: 20),

              // Start / Stop buttons
              isRunning
                  ? ElevatedButton(
                      onPressed: stopBreathing,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                      ),
                      child: Text("Stop", style: TextStyle(fontSize: 18)),
                    )
                  : ElevatedButton(
                      onPressed: startBreathing,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                      ),
                      child: Text("Start", style: TextStyle(fontSize: 18)),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
