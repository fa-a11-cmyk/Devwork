import 'package:flutter/material.dart';
import 'package:apppliaction_with_amal/RoundedIcon.dart';
import 'package:apppliaction_with_amal/rounded_input_filed.dart';
import 'package:apppliaction_with_amal/text_filed_container.dart';
import 'package:apppliaction_with_amal/rounded_password_field.dart';
import 'package:apppliaction_with_amal/roundedButton.dart';

import 'dart:convert';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
class UserPage extends StatelessWidget {
  const UserPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
     
        backgroundColor: Colors.white,
        body: SizedBox(
          width: size.width,
          height: size.height,
          child: SingleChildScrollView(
            child: Stack(
              children: [
                Container(
                  height: 400,
                  width: 500,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image:DecorationImage(
                      image:AssetImage('img/img6666.jpg'),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 420.0),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(50),
                        topRight: Radius.circular(50),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        const SizedBox(height: 20),
                        const Text(
                          "Find the Right Job.\n Discover it on Devwork.\n",
                          style: TextStyle(
                              color: Color(0xff6a22ff),
                              fontFamily: 'OpenSans',
                              fontSize: 25,
                              fontWeight: FontWeight.bold),
                              textAlign: TextAlign.start,
                        ),
                                     const SizedBox(height: 2),
Divider(
  color: Colors.black,  // Couleur de la ligne
  thickness: 1.0,       // Épaisseur de la ligne
),
                                     const SizedBox(height: 10),
                        const Text(
                         
"Millions of jobs. Search by what matters to you and find the one that's right for you..",
                          style: TextStyle(
                              color: Colors.grey,
                              fontFamily: 'OpenSans',
                              fontSize: 12,
                              fontWeight: FontWeight.w600),
                              textAlign: TextAlign.start,
                        ),
                        const SizedBox(height:20),
                        Form(
                          child: Column(
                            children: [
                               SizedBox(),
                              RoundedButton(text: 'Looking for a job ', press: () {Navigator.pushNamed(context, '/job');
                              }),

                              RoundedButton(text: 'Job offers ', press: () {Navigator.pushNamed(context, '/off');
                              }),
                              const SizedBox(
                                height: 10,
                              ),

                              const SizedBox(
                                height: 20,
                              ),

                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
    
    );
  }
}

