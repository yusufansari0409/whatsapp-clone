import 'package:flutter/material.dart';
import 'package:my_app/Widgets/UI.dart';

class Statusscreen extends StatelessWidget {
  Statusscreen({super.key});

  var statusContent = [
    {
      "img": "assests/images/micheal.jpg",
      "name": "Michael",
      "time": "3 min ago",
    },
    {
      "img": "assests/images/trevor.jpg",
      "name": "Trevor",
      "time": "25 min ago",
    },
    {
      "img": "assests/images/franklin.jpg",
      "name": "Franklin",
      "time": "30 min ago",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 10),
          Row(
            children: [
              SizedBox(width: 20),
              UiHelper().CustomText(text: "Status", height: 20),
            ],
          ),
          SizedBox(height: 10),
          ListTile(
            leading: Stack(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(
                    "assests/images/DefaultImage.png",
                  ),
                ),
                Positioned(
                  bottom: 3,
                  right: 5,
                  child: CircleAvatar(
                    radius: 10,
                    backgroundColor: const Color.fromARGB(255, 27, 144, 89),
                    child: Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
            title: UiHelper().CustomText(text: "My Status", height: 20),
            subtitle: UiHelper().CustomText(
              text: "Tap to add status update",
              height: 15,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                SizedBox(width: 10),
                SizedBox(height: 15),
                UiHelper().CustomText(text: "Recent Updates", height: 15),
              ],
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage(
                      statusContent[index]["img"].toString(),
                    ),
                  ),
                  title: UiHelper().CustomText(
                    text: statusContent[index]["name"].toString(),
                    height: 15,
                    fontweight: FontWeight.bold,
                  ),
                  subtitle: UiHelper().CustomText(
                    text: statusContent[index]["time"].toString(),
                    height: 13,
                  ),
                );
              },
              itemCount: statusContent.length,
            ),
          ),
        ],
      ),
    );
  }
}
