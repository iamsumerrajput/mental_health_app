import 'package:flutter/material.dart';

class ScreenTimeScreen extends StatefulWidget {
  @override
  _ScreenTimeScreenState createState() => _ScreenTimeScreenState();
}

class _ScreenTimeScreenState extends State<ScreenTimeScreen> {
  double hours = 2;
  String? usageCategory;

  final List<String> categories = [
    "📘 Study / Work",
    "🎮 Gaming",
    "🎥 Entertainment",
    "💬 Social Media",
    "🛍️ Online Shopping",
    "🤷 Just Scrolling / Bored"
  ];

  void saveScreenTime() {
    if (usageCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select usage purpose"))
      );
      return;
    }

    // TODO: Firebase insert
    print("Screen Time: $hours hr");
    print("Usage Type: $usageCategory");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Screen time saved successfully"))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Screen Time Tracker"),
        backgroundColor: Colors.orange.shade600,
      ),
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("How much time did you spend on your phone today?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            SizedBox(height: 10),

            Center(
              child: Text(
                "${hours.toStringAsFixed(1)} hrs",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
            Slider(
              min: 0,
              max: 12,
              divisions: 24,
              label: "${hours.toStringAsFixed(1)} hrs",
              value: hours,
              onChanged: (val) => setState(() => hours = val),
            ),
            SizedBox(height: 20),

            Text("What was the main purpose of screen usage?",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            SizedBox(height: 8),

            Wrap(
              spacing: 8,
              children: categories.map((c) {
                return ChoiceChip(
                  label: Text(c),
                  selected: usageCategory == c,
                  onSelected: (_) => setState(() => usageCategory = c),
                );
              }).toList(),
            ),

            Spacer(),

            Center(
              child: ElevatedButton(
                onPressed: saveScreenTime,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade600,
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                ),
                child: Text("Save Entry", style: TextStyle(fontSize: 18)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
