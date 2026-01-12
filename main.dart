import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // 1. Added this
import 'firebase_options.dart'; // 2. This file is created by 'flutterfire configure'

void main() async {
  // 3. This ensures the Flutter engine is ready before we start Firebase
  WidgetsFlutterBinding.ensureInitialized();
  
  // 4. This connects your app to your specific Google Firebase project
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Optional: hides the "Debug" banner
      home: Scaffold(
        body: Center(
          child: Text(
            'Firebase is Ready!', // Changed this to verify success
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}