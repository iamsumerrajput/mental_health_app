// Generated placeholder Firebase options for web. Replace values with your
// project's real Firebase configuration (use `flutterfire configure`).
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return const FirebaseOptions(
        apiKey: 'REPLACE_WITH_API_KEY',
        authDomain: 'REPLACE_WITH_PROJECT.firebaseapp.com',
        projectId: 'REPLACE_WITH_PROJECT_ID',
        storageBucket: 'REPLACE_WITH_PROJECT.appspot.com',
        messagingSenderId: 'REPLACE_WITH_SENDER_ID',
        appId: '1:REPLACE:web:REPLACE',
        measurementId: 'G-REPLACE',
      );
    }

    throw UnsupportedError(
        'DefaultFirebaseOptions are not supported for this platform.\n'
        'Run `flutterfire configure` and replace this file with the generated options.');
  }
}
