import 'package:flutter/material.dart';
import 'phq9.dart';
import 'gad7.dart';

class AssessmentHomeScreen extends StatelessWidget {
  const AssessmentHomeScreen({super.key});

  Widget buildCard(BuildContext context, String title, Widget page) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Container(
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        child: Center(
          child: Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mental Health Assessments"), backgroundColor: Colors.teal),
      backgroundColor: Colors.teal.shade50,
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          children: [
            SizedBox(height: 10),
            buildCard(context, "PHQ-9 Depression Test", Phq9Screen()),
            SizedBox(height: 18),
            buildCard(context, "GAD-7 Anxiety Test", Gad7Screen()),
          ],
        ),
      ),
    );
  }
}
