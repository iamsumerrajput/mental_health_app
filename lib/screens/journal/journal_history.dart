import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'journal_view.dart';

class JournalHistory extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: Text("Journal History"), backgroundColor: Colors.teal),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("users")
            .doc(user!.uid)
            .collection("journalEntries")
            .orderBy("timestamp", descending: true)
            .snapshots(),
        builder: (context, snap) {
          if (!snap.hasData) return Center(child: CircularProgressIndicator());

          if (snap.data!.docs.isEmpty) {
            return Center(child: Text("No journal entries yet"));
          }

          return ListView(
            children: snap.data!.docs.map((doc) {
              String preview = doc["content"].length > 80
                  ? doc["content"].substring(0, 80) + "..."
                  : doc["content"];

              return ListTile(
                title: Text(preview),
                subtitle: Text(doc["timestamp"].toDate().toString()),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => JournalView(
                        content: doc["content"],
                        time: doc["timestamp"].toDate(),
                      ),
                    ),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
