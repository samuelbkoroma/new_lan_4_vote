import 'package:flutter/material.dart';
import 'package:lan4vote/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lan 4 vot',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: const Color(0xfffdfcff)),
      home: const Splash(),
    );
  }
}
