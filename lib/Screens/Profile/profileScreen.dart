import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_app/Screens/HomeScreen/homeScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class ProfileScreen extends StatefulWidget {
  ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController nameController = TextEditingController();
  File? pickedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            UiHelper().CustomText(
              text: "Profile info",
              height: 25,
              color: Color.fromARGB(255, 30, 200, 121),
              fontweight: FontWeight.bold,
            ),
            SizedBox(height: 30),
            UiHelper().CustomText(
              text: "Please provide your name and an optional ",
              height: 17,
            ),
            UiHelper().CustomText(text: " profile photo ", height: 17),
            SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                _openBottom(context);
              },
              child: pickedImage == null
                  ? CircleAvatar(
                      radius: 80,
                      backgroundColor: const Color.fromARGB(255, 193, 192, 192),
                      child: Icon(
                        Icons.camera_alt_rounded,
                        size: 50,
                        color: const Color.fromARGB(255, 84, 84, 84),
                      ),
                    )
                  : CircleAvatar(
                      radius: 80,
                      backgroundColor: const Color.fromARGB(255, 193, 192, 192),
                      backgroundImage: FileImage(pickedImage!),
                    ),
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  child: TextField(
                    controller: nameController,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      hintText: "Type your name here",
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
                SizedBox(
                  width: 13,
                  child: Icon(Icons.emoji_emotions_outlined, size: 40),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: UiHelper().CustomButton(
        callback: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
        },
        buttonname: "Next",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  _openBottom(BuildContext constext) {
    return showModalBottomSheet(
      backgroundColor: Colors.transparent,
      context: constext,
      builder: (BuildContext constext) {
        return Container(
          height: 200,
          width: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                children: [
                  IconButton(
                    onPressed: () {
                      _pickImage(ImageSource.camera);
                    },
                    icon: Icon(
                      Icons.camera_enhance,
                      size: 80,
                      color: Colors.grey,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      _pickImage(ImageSource.gallery);
                    },
                    icon: Icon(
                      Icons.image_outlined,
                      size: 80,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ye image lagane ke waste use karte hai or hamne image_picker pakage ka use kya hai
  _pickImage(ImageSource imgSource) async {
    try {
      final photo = await ImagePicker().pickImage(source: imgSource);
      if (photo == null) return "Sorry";
      File temp = File(photo.path);
      setState(() {
        pickedImage = temp;
      });
    } catch (e) {
      return ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Color.fromARGB(255, 30, 200, 121),
          duration: Duration(seconds: 3),
        ),
      );
    }
  }
}
