main.dart


import 'package:flutter/material.dart';
import 'home.dart';


void main() {
  runApp(const SpiderVerseApp());
}


class SpiderVerseApp extends StatelessWidget {
  const SpiderVerseApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "SpiderVerse Maps",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff0D1117),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}