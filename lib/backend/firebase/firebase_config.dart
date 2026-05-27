import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyDiO7iji4Tolqn_mr_wdfxYSi36IOc0Np0",
            authDomain: "d-i-u-conecta-5hq7h1.firebaseapp.com",
            projectId: "d-i-u-conecta-5hq7h1",
            storageBucket: "d-i-u-conecta-5hq7h1.appspot.com",
            messagingSenderId: "156437620901",
            appId: "1:156437620901:web:537540634b5bff92fcc54c"));
  } else {
    await Firebase.initializeApp();
  }
}
