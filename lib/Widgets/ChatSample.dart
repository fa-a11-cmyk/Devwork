import 'package:custom_clippers/custom_clippers.dart';
import 'package:flutter/material.dart';

class ChatSample extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right:80),
          child: ClipPath(
            clipper:UpperNipMessageClipper(MessageType.receive),
            child: Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  boxShadow:[
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: Offset(3,3),
                    ),
                  ],
                ),
                child: Text(
                  "Hi Developer How Are You ?",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                )
            ),
          ),
        ),

        Padding(
          padding: EdgeInsets.only(top:20, left: 80),
          child: ClipPath(
            clipper:LowerNipMessageClipper(MessageType.send),
            child: Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.only(left: 20, top: 10, bottom: 25, right: 20),
                decoration: BoxDecoration(
                  color:  Color(0xff6a22ff),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 2,
                      blurRadius: 10,
                      offset: Offset(0,3),
                    ),
                  ],
                ),
                child: Text(
                  "Hello Prgrammer, i am fine tha,ks for asking what about you.I hope you will be fine ",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                )
            ),
          ),
        ),
      ],
    );
  }
}