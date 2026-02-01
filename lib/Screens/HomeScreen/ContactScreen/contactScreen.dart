
import 'package:flutter/material.dart';
import 'package:my_app/Widgets/UI.dart';

class Contactscreen extends StatelessWidget {
  Contactscreen({super.key});

  var contactContent = [
    {
      "img":"assests/images/micheal.jpg",
      "name":"Micheal",
      "status":"Busy",
    },
    {
      "img":"assests/images/trevor.jpg",
      "name":"Trevor",
      "status":"Cool",
    },
    {
      "img":"assests/images/franklin.jpg",
      "name":"Franklin",
      "status":"Busy",
    },
    {
      "img":"assests/images/trevor.jpg",
      "name":"Trevor",
      "status":"Cool",
    },
    {
      "img":"assests/images/franklin.jpg",
      "name":"Franklin",
      "status":"Busy",
    },
    {
      "img":"assests/images/micheal.jpg",
      "name":"Micheal",
      "status":"Busy",
    },
    {
      "img":"assests/images/trevor.jpg",
      "name":"Trevor",
      "status":"Cool",
    },
    {
      "img":"assests/images/franklin.jpg",
      "name":"Franklin",
      "status":"Busy",
    },
    {
      "img":"assests/images/micheal.jpg",
      "name":"Micheal",
      "status":"Busy",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: UiHelper().CustomText(text: "Select Contact", height: 15,color: Colors.white),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          IconButton(onPressed: (){},icon: Icon(Icons.more_vert_sharp),)
        ],
      ),
      body: ListView.builder(itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            radius: 45,
            backgroundImage: AssetImage(contactContent[index]["img"].toString()),
          ),
          title: UiHelper().CustomText(text: contactContent[index]["name"].toString(), height: 20,fontweight: FontWeight.bold),
          subtitle: UiHelper().CustomText(text: contactContent[index]["status"].toString(), height: 15),
          );
      },itemCount: contactContent.length,),
    );
  }
}