import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Phq9Screen extends StatefulWidget {
  @override
  _Phq9ScreenState createState() => _Phq9ScreenState();
}

class _Phq9ScreenState extends State<Phq9Screen> {
  List<int?> answers = List.filled(9, null);
  bool loading = false;

  final List<String> questions = [
    "Little interest or pleasure in doing things",
    "Feeling down, depressed, or hopeless",
    "Trouble sleeping or sleeping too much",
    "Feeling tired or having little energy",
    "Poor appetite or overeating",
    "Feeling bad about yourself",
    "Trouble concentrating on things",
    "Moving / speaking slowly or fidgety",
    "Thoughts of self-harm or hurting yourself"
  ];

  Future<void> submit() async {
    if (answers.contains(null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please answer all questions.")),
      );
      return;
    }

    int score = answers.fold(0, (sum, item) => sum + (item ?? 0));

    setState(() => loading = true);
    User? user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance
        .collection("users")
        .doc(user!.uid)
        .collection("assessments")
        .add({
      "type": "PHQ-9",
      "score": score,
      "timestamp": DateTime.now()
    });

    setState(() => loading = false);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Your Score: $score"),
        content: Text(getResult(score)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("OK"))
        ],
      ),
    );
  }

  String getResult(int score) {
    if (score <= 4) return "Minimal Depression";
    if (score <= 9) return "Mild Depression";
    if (score <= 14) return "Moderate Depression";
    if (score <= 19) return "Moderately Severe Depression";
    return "Severe Depression — Seek professional help";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PHQ-9 Assessment"), backgroundColor: Colors.teal),
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (_, i) => Card(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${i + 1}. ${questions[i]}", style: TextStyle(fontWeight: FontWeight.bold)),
                        for (int v = 0; v <= 3; v++)
                          RadioListTile(
                            title: Text(valueText(v)),
                            value: v,
                            groupValue: answers[i],
                            onChanged: (val) => setState(() => answers[i] = val),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: loading ? null : submit,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: loading ? CircularProgressIndicator(color: Colors.white) : Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }

  String valueText(int value) {
    switch (value) {
      case 0: return "Not at all";
      case 1: return "Several days";
      case 2: return "More than half the days";
      case 3: return "Nearly every day";
    }
    return "";
  }
}
