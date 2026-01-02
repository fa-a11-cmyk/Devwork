import 'package:flutter/material.dart';
import 'package:apppliaction_with_amal/Login_screen.dart';
import 'package:apppliaction_with_amal/text_filed_container.dart';
import 'package:apppliaction_with_amal/rounded_input_filed.dart';



class RoundedPasswordField extends StatefulWidget {
  RoundedPasswordField({Key? key}) : super(key: key);

  @override
  _RoundedPasswordFieldState createState() => _RoundedPasswordFieldState();
}

class _RoundedPasswordFieldState extends State<RoundedPasswordField> {
  bool _obscureText = true;

  void togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFieldContainer(

    child: TextFormField(
    obscureText: _obscureText,
    decoration: InputDecoration(
     
 icon: Icon(
   Icons.lock,
     color: Colors.white,
  ),
  
  hintText:'Password',
  hintStyle: const TextStyle(fontFamily: 'OpenSans' , color: Colors.white),
  
  
   
    suffixIcon: IconButton(
    icon: Icon(
    _obscureText ? Icons.visibility : Icons.visibility_off,
    color: Colors.grey,
    ),
    onPressed: togglePasswordVisibility,
    ),
    border: InputBorder.none,
    ),
    ),
    );


  }
}
