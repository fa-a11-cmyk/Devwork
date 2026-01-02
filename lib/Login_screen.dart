import 'package:flutter/material.dart';
import 'package:apppliaction_with_amal/RoundedIcon.dart';
import 'package:apppliaction_with_amal/rounded_input_filed.dart';
import 'package:apppliaction_with_amal/text_filed_container.dart';
import 'package:apppliaction_with_amal/rounded_password_field.dart';
import 'package:apppliaction_with_amal/roundedButton.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:google_sign_in/google_sign_in.dart';

import 'Imagebutton.dart';
class LoginScreen extends StatelessWidget {
 LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: SizedBox(

          width: size.width,
          height: size.height,
          child: SingleChildScrollView(

            child: Stack(
              children: [

                Container(

                    height:450,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image:DecorationImage(
                        image:AssetImage('img/dd.png'),
                      ),
                    ) ),
                /*Container(
                height: 250,
                width:550,
                decoration: BoxDecoration(
                  image:DecorationImage(
                    image:AssetImage('img/img8787.jpg'),
                  ),
                ),
                ),*/
                Padding(
                  padding: const EdgeInsets.only(top: 320.0),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(100),
                        topRight: Radius.circular(100),
                        bottomLeft: Radius.circular(100),
                       bottomRight: Radius.circular(100),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                       
                        Form(
                          child: Column(
                            children: [
                           RoundedInputField(
                                  hintText: "Email", icon: Icons.email   ),
                               RoundedPasswordField (
                               ),
                              TextButton(
                                onPressed: () {  Navigator.pushNamed(context, '/forg');},
                                child:Text(
                                  'Forget Password',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              RoundedButton(text: 'LOGIN', press: () {Navigator.pushNamed(context, '/chek');
                              }),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                  height: 140,
                              width: 160,
                              child:Center(
                                child: ImageButton(
                                  onPressed: () {
                                    Navigator.pushNamed(context, '/auth');
                                  },
                                  child: Image.asset('img/ic.png'),
                                ),

                              )),
                              const SizedBox(
                                height: 10,
                              ),
                              TextButton(
                              onPressed: () {  Navigator.pushNamed(context, '/Signup');},
                              child:Text(
                            'Sign Up',
                            style: TextStyle(
                              fontSize: 19,
                              color: Colors.grey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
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
      ),
    );
  }
}
/*iconButton(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: const [
      RoundedIcon(imageUrl: "img/img102.jpg"),
      SizedBox(
        width: 20,
      ),
      RoundedIcon(imageUrl: "img/img101.png"),
      SizedBox(
        width: 20,
      ),
    ],
  );
}*/