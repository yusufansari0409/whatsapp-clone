import 'package:flutter/material.dart';
import 'package:my_app/Widgets/UI.dart';

class Callscreen extends StatelessWidget {
   var  arrCalls=[
    {
      "img":"assests/images/franklin.jpg",
      "name":"Micheal",
      "time":"15 min ago",
    },
    {
      "img":"assests/images/trevor.jpg",
      "name":"Trevor",
      "time":"30 min ago",
    },
    {
      "img":"assests/images/franklin.jpg",
      "name":"Franklin",
      "time":"50 min ago",
    },
     {
      "img":"assests/images/franklin.jpg",
      "name":"Micheal",
      "time":"15 min ago",
    },
    {
      "img":"assests/images/trevor.jpg",
      "name":"Trevor",
      "time":"30 min ago",
    },
    {
      "img":"assests/images/franklin.jpg",
      "name":"Franklin",
      "time":"50 min ago",
    },
   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        children: [
          SizedBox(height: 15,),
          Row(
            children: [
              SizedBox(width: 10,),
              UiHelper().CustomText(text: "Recent ", height: 20)
            ],
          ),
          SizedBox(height: 20,),
          Expanded(
            child: ListView.builder(itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage(arrCalls[index]["img"].toString()),
                ),
                title: UiHelper().CustomText(text: arrCalls[index]["name"].toString(), height: 15),
                subtitle: UiHelper().CustomText(text: arrCalls[index]["time"].toString(), height: 13),
                trailing: Icon(Icons.phone, color: Colors.green,),
              );
            },itemCount: arrCalls.length,
            ),
          )
        ],
      ),
    );
  }
}