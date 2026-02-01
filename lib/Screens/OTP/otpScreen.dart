import 'package:flutter/material.dart';
import 'package:my_app/Screens/Login/LoginScreen.dart';
import 'package:my_app/Screens/OnBoarding/OnBoardingScreen.dart';
import 'package:my_app/Screens/Profile/profileScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class OTPScreen extends StatefulWidget {
  String phoneNumber;
  OTPScreen({required this.phoneNumber});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  TextEditingController otp1 = TextEditingController();

  TextEditingController otp2 = TextEditingController();

  TextEditingController otp3 = TextEditingController();

  TextEditingController otp4 = TextEditingController();

  TextEditingController otp5 = TextEditingController();

  TextEditingController otp6 = TextEditingController();

  Widget build(BuildContext constext) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            UiHelper().CustomText(
              text: "Verifying your number",
              height: 25,
              color: Color.fromARGB(255, 30, 200, 121),
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 20),
            UiHelper().CustomText(
              text: "You've tried to register +91 ${widget.phoneNumber}",
              height: 17,
            ),
            UiHelper().CustomText(
              text: "recently. Wait before requesting an sms  or a call",
              height: 17,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UiHelper().CustomText(text: "with your code", height: 17),

                // Text ke button ke upar koi kaam kar wana ho tb GestureDetector() ka use karte hai
                // Simple text ko button me convert karta hai
                GestureDetector(
                  onTap: () {
                    Navigator.pop(constext);
                  },
                  child: UiHelper().CustomText(
                    text: "Wrong number?",
                    height: 17,
                    color: Color.fromARGB(255, 30, 200, 121),
                    fontweight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                SizedBox(height: 70),
                UiHelper().customContainer(otp1),
                UiHelper().customContainer(otp2),
                UiHelper().customContainer(otp3),
                UiHelper().customContainer(otp4),
                UiHelper().customContainer(otp5),
                UiHelper().customContainer(otp6),
              ],
            ),
            SizedBox(height: 30),
            UiHelper().CustomText(
              text: "Didn't receive code?",
              height: 17,
              color: Color.fromARGB(255, 30, 200, 121),
              fontweight: FontWeight.bold,
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper().CustomButton(
        callback: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProfileScreen()),
          );
        },
        buttonname: "Next",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
