import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:projek/screens/home/home_screen.dart';
// import 'package:riverpod_project/screens/home/home_screen.dart';
// Import the generated file
import 'firebase_options.dart';

void main() async {
  await Firebase.initializeApp
  (options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override 
  Widget build(BuildContext context) {
    return ProviderScope(child:MaterialApp(
      title: "project Faqih",
      debugShowCheckedModeBanner: false,
      // showSemanticsDebugger: false,
      home: HomeScreen(),
    ));
  }
}
