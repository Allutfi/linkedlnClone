import 'package:applikasi_linkedln/screen/home_screen.dart';
import 'package:applikasi_linkedln/screen/create_post.dart';
import 'package:applikasi_linkedln/screen/gesture_guide.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const LinkedInApp());
}

class LinkedInApp extends StatelessWidget {
  const LinkedInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LinkedIn UI',
      // Register named routes so parts of the app can use Navigator.pushNamed
      routes: {
        '/posting': (context) => const CreatePostScreen(),
        '/gesture-guide': (context) => const GestureGuideScreen(),
      },
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF1B1B1B),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF242526),
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
