import 'package:flutter/material.dart';

class JournalView extends StatelessWidget {
  final String content;
  final DateTime time;

  JournalView({required this.content, required this.time});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Journal Entry"), backgroundColor: Colors.teal),
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              time.toString(),
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  content,
                  style: TextStyle(fontSize: 18, height: 1.4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
