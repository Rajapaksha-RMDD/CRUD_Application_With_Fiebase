import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'navigation_menu.dart'; // New file for navigation

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
    print("Firebase connected successfully!");
  } catch (e) {
    print("Firebase error: $e");
    // The app will still try to run even if Firebase fails
  }
  runApp(const StudentManagementApp());
}

class StudentManagementApp extends StatelessWidget {
  const StudentManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Management System',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const NavigationMenu(), // Point home to the Navigation Menu
    );
  }
}
