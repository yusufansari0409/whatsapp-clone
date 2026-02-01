import 'package:flutter/material.dart';
import 'package:my_app/Screens/HomeScreen/ContactScreen/contactScreen.dart';
import 'package:my_app/Widgets/UI.dart';

class Chatscreen extends StatelessWidget {
  Chatscreen({super.key});
  var arrContent = [
    {
      "image": "",
      "name": "Yusuf",
      "lastMsg": "Hello",
      "msg": "5",
      "time": "02:12pm",
    },
    {
      "image": "",
      "name": "Yaqoob",
      "lastMsg": "hi",
      "msg": "3",
      "time": "04:12am",
    },
    {
      "image": "logo.png",
      "name": "Saif",
      "lastMsg": "bye",
      "msg": "2",
      "time": "03:12pm",
    },
    {
      "image": "",
      "name": "Yusuf",
      "lastMsg": "Hello",
      "msg": "5",
      "time": "02:12pm",
    },
    {
      "image": "",
      "name": "Yaqoob",
      "lastMsg": "hi",
      "msg": "3",
      "time": "04:12am",
    },
    {
      "image": "logo.png",
      "name": "Saif",
      "lastMsg": "bye",
      "msg": "2",
      "time": "03:12pm",
    },
    {
      "image": "",
      "name": "Yusuf",
      "lastMsg": "Hello",
      "msg": "5",
      "time": "02:12pm",
    },
    {
      "image": "",
      "name": "Yaqoob",
      "lastMsg": "hi",
      "msg": "3",
      "time": "04:12am",
    },
    {
      "image": "logo.png",
      "name": "Saif",
      "lastMsg": "bye",
      "msg": "2",
      "time": "03:12pm",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 45,
              backgroundImage: NetworkImage(
                arrContent[index]["image"].toString(),
              ),
            ),
            title: UiHelper().CustomText(
              text: arrContent[index]["name"].toString(),
              height: 15,
              fontweight: FontWeight.bold,
            ),
            subtitle: UiHelper().CustomText(
              text: arrContent[index]["lastMsg"].toString(),
              height: 13,
            ),
            trailing: Column(
              children: [
                UiHelper().CustomText(
                  text: arrContent[index]["time"].toString(),
                  height: 12,
                ),
                CircleAvatar(
                  radius: 12,
                  backgroundColor: const Color.fromARGB(255, 30, 200, 121),
                  child: UiHelper().CustomText(
                    text: arrContent[index]["msg"].toString(),
                    height: 12,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          );
        },
        itemCount: arrContent.length,
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Contactscreen()));
        },
        child: CircleAvatar(
          radius: 40,
          backgroundColor: Color.fromARGB(255, 30, 200, 121),
          child: Icon(Icons.message,size: 40,color: Colors.white),
        ),
      )
    );
  }
}
