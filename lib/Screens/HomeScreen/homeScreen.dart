import 'package:flutter/material.dart';
import 'package:my_app/Screens/HomeScreen/Call/callScreen.dart';
import 'package:my_app/Screens/HomeScreen/Camera/cameraScreen.dart';
import 'package:my_app/Screens/HomeScreen/Chats/chatScreen.dart';
import 'package:my_app/Screens/HomeScreen/Status/statusScreen.dart';
import 'package:my_app/Screens/Login/LoginScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: UiHelper().CustomText(
            text: "WhatsApp",
            height: 25,
            fontweight: FontWeight.bold,
            color: Colors.white,
          ),
          toolbarHeight: 90,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.camera_alt_outlined)),
              Tab(text: "CHATS"),
              Tab(text: "STATUS"),
              Tab(text: "CALLS"),
            ],
            indicatorColor: Colors.white,
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.search),
              iconSize: 30,
            ),
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Loginscreen()),
                );
              },
              icon: Icon(Icons.logout_outlined),
            ),
          ],
        ),
        body: TabBarView(
          children: [
            Camerascreen(),
            Chatscreen(),
            Statusscreen(),
            Callscreen(),
          ],
        ),
      ),
    );
  }
}
