
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import '../Widgets/ChatBottomSheet.dart';
import '../Widgets/ChatSample.dart';
class ChatPage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      // for custom size of app Bar
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70.0),
        child: Padding(
          padding: EdgeInsets.only(top:5),
          child: AppBar(
            backgroundColor:  Color(0xff6a22ff),
            leadingWidth: 30,
            title: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset("img/avat.png",
                    height: 45,
                    width: 45,
                  ),
                ),
                Padding(padding: EdgeInsets.only(left: 10),
                  child: Text("Programmer",
                    style: TextStyle(
                      color: Color(0xfff9fcfc),
                    ),

                  ),
                ),
              ],
            ),
            actions: [
              Padding(padding: EdgeInsets.only(right: 25),
                child: Icon(
                  Icons.call,
                  color: Colors.white,
                ),
              ),
              Padding(padding: EdgeInsets.only(right: 25),
                child: Icon(
                  Icons.video_call,
                  color: Colors.white,
                ),)
            ],
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.only(top:20, left:20, right: 20,bottom: 80),
        children: [
          ChatSample(),
          ChatSample(),
          ChatSample(),
          ChatSample(),
          ChatSample(),
        ],
      ),
      bottomSheet:ChatBottomSheet(),
    );
  }
}