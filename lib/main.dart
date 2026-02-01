import 'package:flutter/material.dart';
import 'package:my_app/Screens/HomeScreen/homeScreen.dart';
import 'package:my_app/Screens/Splash/splashScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "WhatsApp",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 30, 200, 121),
        ),
        useMaterial3: false,
        fontFamily: "Regular",
      ),
      home: HomeScreen(),
    );
  }
}
