import 'dart:async';

import 'package:flutter/material.dart';
import 'package:my_app/Screens/OnBoarding/OnBoardingScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class Splashscreen extends StatefulWidget {
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assests/images/path54.png",
              color:  Color.fromARGB(255, 30, 200, 121),
            ),
            SizedBox(height: 20),
            UiHelper().CustomText(
              text: "WhatsApp",
              height: 20,
              fontweight: FontWeight.bold,
            ),
          ],
        ),
      ),
    );
  }
}
