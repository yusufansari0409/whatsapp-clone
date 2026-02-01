import 'package:flutter/material.dart';
import 'package:my_app/Screens/Login/LoginScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class OnBoardingScreen extends StatelessWidget {
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assests/images/Second_img.png"),
            SizedBox(height: 20),
            UiHelper().CustomText(
              text: "WelCome to WhatsApp ",
              height: 20,
              fontweight: FontWeight.bold,
              color: Colors.black,
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper().CustomText(text: "Read out", height: 14),
                UiHelper().CustomText(
                  text: " Our Privacy Policy. ",
                  height: 14,
                  color: Colors.blue,
                ),
                UiHelper().CustomText(
                  text: "Tap 'Agree and continue''",
                  height: 14,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper().CustomText(text: "to accept the", height: 14),
                UiHelper().CustomText(
                  text: "Teams of Service",
                  height: 14,
                  color: Colors.blue,
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper().CustomButton(
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Loginscreen()),
          );
        },
        buttonname: "AGREE AND CONTINUE",
      ),
      // Button ki location batane ke liye hai
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
