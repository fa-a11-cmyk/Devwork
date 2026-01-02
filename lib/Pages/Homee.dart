

import 'package:flutter/material.dart';

import '../Widgets/ActiveChats.dart';
import '../Widgets/RecentChats.dart';
class Homee extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        backgroundColor:  Color(0xff6a22ff),
          actions: [
            Padding(padding: EdgeInsets.symmetric(horizontal: 15),
              child: Icon(Icons.notification_add),
            )
          ]
      ),
      body: ListView(children: [
        Padding(padding: EdgeInsets.symmetric(
            vertical: 25, horizontal: 20),
          child: Text("Messages", style: TextStyle(color: Color(0xff30BFBF),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          ),
        ),
        Padding(padding: EdgeInsets.symmetric(horizontal: 15),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
                color: Colors.white70,
                borderRadius: BorderRadius.circular(20,),
                boxShadow: [
                  BoxShadow(color: Colors.grey.withOpacity(0.5),
                    blurRadius: 10,
                    spreadRadius: 2,
                    offset: Offset(0, 3),
                  )
                ]
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 300,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    child: TextFormField(
                      decoration: InputDecoration(
                        hintText: "Search",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                Icon(Icons.search,
                    color:  Color(0xff6a22ff)
                ),
              ],
            ),
          ),
        ),
        ActiveChats(),
        RecentChats(),
      ],),
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        backgroundColor: Color(0xff6a22ff),
        child: Icon(Icons.message),
      ),


    );
  }
}