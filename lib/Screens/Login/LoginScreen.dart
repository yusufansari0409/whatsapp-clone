// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:my_app/Screens/OTP/otpScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class Loginscreen extends StatefulWidget {
  Loginscreen();
  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController phoneController = TextEditingController();
  String selectedCountry = "India";
  List<String> countries = ["India", "America", "Pakistan", "Germany"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 40),
          Center(
            child: UiHelper().CustomText(
              text: "Enter your phone number",
              height: 25,
              color: Color.fromARGB(255, 30, 200, 121),
              fontweight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          UiHelper().CustomText(
            text: "WhatsApp will need to verify your phone",
            height: 17,
          ),
          UiHelper().CustomText(
            text: "  number. Carrier charges may apply",
            height: 17,
          ),
          UiHelper().CustomText(
            text: "  What's my number? ",
            height: 17,
            color: Color.fromARGB(255, 30, 200, 121),
            fontweight: FontWeight.bold,
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.only(left: 50, right: 50),
            child: DropdownButtonFormField(
              items: countries.map((String country) {
                return DropdownMenuItem(child: Text(country), value: country);
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCountry = value!;
                });
              },
              value: selectedCountry,
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 30, 200, 121),
                  ),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 30, 200, 121),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 40,
                child: TextField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: "+91",
                    border: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 30, 200, 121),
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 30, 200, 121),
                      ),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 30, 200, 121),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 10),
              SizedBox(
                width: 261,
                child: TextField(
                  keyboardType: TextInputType.number,
                  controller: phoneController,
                  decoration: InputDecoration(
                    border: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 30, 200, 121),
                      ),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 30, 200, 121),
                      ),
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 30, 200, 121),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: UiHelper().CustomButton(
        callback: () {
          login(phoneController.text.toString());
        },
        buttonname: "Next",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  login(String phoneNumber) {
    if (phoneNumber == "") {
      return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Please enter phone number"),
          backgroundColor: Color.fromARGB(255, 30, 200, 121),
        ),
      );
    }
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => OTPScreen(phoneNumber: phoneNumber),
      ),
    );
  }
}
