import 'package:flutter/material.dart';

class SleepTrackerScreen extends StatefulWidget {
  @override
  _SleepTrackerScreenState createState() => _SleepTrackerScreenState();
}

class _SleepTrackerScreenState extends State<SleepTrackerScreen> {
  double sleepHours = 7; 
  String? sleepQuality;
  TimeOfDay? bedTime;
  TimeOfDay? wakeTime;

  final List<String> qualityOptions = [
    "😴 Very Poor",
    "😕 Poor",
    "🙂 Average",
    "😊 Good",
    "😄 Excellent"
  ];

  Future<void> pickTime(bool isBedTime) async {
    TimeOfDay initialTime = TimeOfDay.now();
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked != null) {
      setState(() {
        if (isBedTime) {
          bedTime = picked;
        } else {
          wakeTime = picked;
        }
      });
    }
  }

  void saveSleepEntry() {
    if (sleepQuality == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select sleep quality"))
      );
      return;
    }

    // TODO: Integrate Firebase
    print("Sleep Hours: $sleepHours");
    print("Sleep Quality: $sleepQuality");
    print("Bed Time: ${bedTime?.format(context) ?? '--'}");
    print("Wake Time: ${wakeTime?.format(context) ?? '--'}");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Sleep data saved!"))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sleep Tracker"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("How many hours did you sleep?", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              SizedBox(height: 10),

              Center(
                child: Text(
                  "${sleepHours.toStringAsFixed(1)} hrs",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ),
              Slider(
                min: 0,
                max: 12,
                divisions: 24,
                value: sleepHours,
                label: "${sleepHours.toStringAsFixed(1)} hrs",
                onChanged: (val) => setState(() => sleepHours = val),
              ),
              SizedBox(height: 20),

              Text("How was your sleep quality?", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              SizedBox(height: 8),

              Wrap(
                spacing: 10,
                children: qualityOptions.map((q) {
                  return ChoiceChip(
                    label: Text(q),
                    selected: sleepQuality == q,
                    onSelected: (_) => setState(() => sleepQuality = q),
                  );
                }).toList(),
              ),
              SizedBox(height: 25),

              Text("Optional: Sleep Time Details", 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),

              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Bed Time:", style: TextStyle(fontSize: 16)),
                  ElevatedButton(
                    onPressed: () => pickTime(true),
                    child: Text(bedTime == null 
                      ? "Select" 
                      : bedTime!.format(context)),
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Wake Time:", style: TextStyle(fontSize: 16)),
                  ElevatedButton(
                    onPressed: () => pickTime(false),
                    child: Text(wakeTime == null 
                      ? "Select" 
                      : wakeTime!.format(context)),
                  ),
                ],
              ),

              SizedBox(height: 35),

              Center(
                child: ElevatedButton(
                  onPressed: saveSleepEntry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: EdgeInsets.symmetric(horizontal: 35, vertical: 14),
                  ),
                  child: Text("Save Entry", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
