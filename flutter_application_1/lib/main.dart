import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // 1. Import the generated file
import 'screens/splash.dart'; // Keep your splash screen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Initialize Firebase using the generated options
  // This automatically picks the right keys for Web, Android, or iOS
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
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
