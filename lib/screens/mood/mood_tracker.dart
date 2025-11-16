import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MoodTracker extends StatefulWidget {
  @override
  _MoodTrackerState createState() => _MoodTrackerState();
}

class _MoodTrackerState extends State<MoodTracker> {
  int? selectedMood;
  TextEditingController noteController = TextEditingController();
  bool isLoading = false;

  final List<Map<String, dynamic>> moodOptions = [
    {"emoji": "😊", "label": "Great", "value": 5},
    {"emoji": "🙂", "label": "Good", "value": 4},
    {"emoji": "😐", "label": "Okay", "value": 3},
    {"emoji": "😔", "label": "Not Good", "value": 2},
    {"emoji": "😢", "label": "Sad", "value": 1},
  ];

  Future<void> saveMood() async {
    if (selectedMood == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select a mood first")),
      );
      return;
    }

    setState(() => isLoading = true);

    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    var moodCollection = FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("moodEntries");

    // Check if mood already logged today
    DateTime now = DateTime.now();
    DateTime start = DateTime(now.year, now.month, now.day);
    DateTime end = start.add(Duration(days: 1));

    var exists = await moodCollection
        .where("timestamp", isGreaterThanOrEqualTo: start)
        .where("timestamp", isLessThan: end)
        .get();

    if (exists.docs.isNotEmpty) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("You already logged your mood today!")),
      );
      return;
    }

    await moodCollection.add({
      "value": selectedMood,
      "note": noteController.text.trim(),
      "timestamp": DateTime.now(),
    });

    setState(() {
      isLoading = false;
      selectedMood = null;
      noteController.clear();
    });

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Mood Saved!"),
        content: Text("Thanks for sharing how you feel today 💙"),
        actions: [
          TextButton(
            child: Text("OK"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  Widget moodButton(int value, String emoji, String label) {
    bool isSelected = selectedMood == value;
    return GestureDetector(
      onTap: () => setState(() => selectedMood = value),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal.shade100 : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? Colors.teal : Colors.grey.shade400,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: TextStyle(fontSize: 32)),
            SizedBox(height: 5),
            Text(label,
                style: TextStyle(
                    fontWeight:
                        isSelected ? FontWeight.bold : FontWeight.normal)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mood Tracker"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("How are you feeling today?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),

            // Emoji Buttons
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: moodOptions
                  .map((m) =>
                      moodButton(m["value"], m["emoji"], m["label"]))
                  .toList(),
            ),

            SizedBox(height: 15),

            // Optional Notes
            TextField(
              controller: noteController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                labelText: "Add a note (optional)",
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              maxLines: 2,
            ),

            SizedBox(height: 15),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : saveMood,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text("Save Mood", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
