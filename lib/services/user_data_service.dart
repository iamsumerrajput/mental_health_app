import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserDataService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  String get uid => _auth.currentUser!.uid;

  Future<Map<String, dynamic>> getUserWellnessSummary() async {
    var moodSnap = await _db.collection("users").doc(uid).collection("moodEntries").orderBy("timestamp", descending: true).limit(7).get();
    var sleepSnap = await _db.collection("users").doc(uid).collection("sleepEntries").orderBy("date", descending: true).limit(7).get();
    var screenSnap = await _db.collection("users").doc(uid).collection("screenUsage").orderBy("date", descending: true).limit(7).get();
    var assessSnap = await _db.collection("users").doc(uid).collection("assessments").orderBy("timestamp", descending: true).limit(3).get();

    return {
      "moods": moodSnap.docs.map((d) => d.data()).toList(),
      "sleep": sleepSnap.docs.map((d) => d.data()).toList(),
      "screen": screenSnap.docs.map((d) => d.data()).toList(),
      "assessments": assessSnap.docs.map((d) => d.data()).toList(),
    };
  }
}
