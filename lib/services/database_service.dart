import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  // ---- Mood Tracking ----
  Future<void> saveMood(int value, String emoji, String label, String note) async {
    await _db.collection("users").doc(uid).collection("moods").add({
      "value": value,
      "emoji": emoji,
      "label": label,
      "note": note,
      "timestamp": DateTime.now(),
    });
  }

  // ---- Journal ----
  Future<void> saveJournal(String content) async {
    await _db.collection("users").doc(uid).collection("journal").add({
      "content": content,
      "timestamp": DateTime.now(),
    });
  }

  // ---- Sleep ----
  Future<void> saveSleep(int durationHours, String sleepQuality) async {
    await _db.collection("users").doc(uid).collection("sleep").add({
      "duration": durationHours,
      "quality": sleepQuality,
      "timestamp": DateTime.now(),
    });
  }

  // ---- Screen Time ----
  Future<void> saveScreenTime(int minutes) async {
    await _db.collection("users").doc(uid).collection("screen_time").add({
      "minutes": minutes,
      "timestamp": DateTime.now(),
    });
  }

  // ---- Assessments ----
  Future<void> saveAssessment(String type, int score) async {
    await _db.collection("users").doc(uid).collection("assessments").add({
      "type": type,
      "score": score,
      "timestamp": DateTime.now(),
    });
  }
}
