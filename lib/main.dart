import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'login_page.dart';
import 'pages/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // try {
  //   await Firebase.initializeApp();
  //   debugPrint("Firebase initialized successfully");
  // } catch (e) {
  //   debugPrint("Firebase initialization failed: $e");
  //   // We continue so the app can still show the splash screen and UI
  // }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bihani Ent.',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F204C)),
        useMaterial3: true,
        fontFamily: 'Roboto', // Using default/standard font for now
      ),
      home: const SplashPage(),
    );
  }
}
