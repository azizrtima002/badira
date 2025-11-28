import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBjQo2od-9l6RO4y4I2xKC_R_mB05OY6nI",
            authDomain: "final1-zuw4lx.firebaseapp.com",
            projectId: "final1-zuw4lx",
            storageBucket: "final1-zuw4lx.firebasestorage.app",
            messagingSenderId: "338103553917",
            appId: "1:338103553917:web:0b985925a0b133560dc614"));
  } else {
    await Firebase.initializeApp();
  }
}
