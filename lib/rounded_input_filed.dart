import 'package:flutter/material.dart';
import 'package:apppliaction_with_amal/Login_screen.dart';
import 'package:apppliaction_with_amal/text_filed_container.dart';
import 'googlefacebook.dart';
import 'package:http/http.dart' as http;

class RoundedInputField extends StatelessWidget {
  TextEditingController _emailController = TextEditingController();
  String _errorMessage = '';

 RoundedInputField({Key? key, this.hintText, this.icon = Icons.person})
      : super(key: key);
  final String? hintText;
  final IconData icon;

  Future<void> _login() async {
    final String apiUrl = 'http://127.0.0.1:8000/api/get-user';

    final response = await http.post(
      Uri.parse(apiUrl),
      body: {
        'email': _emailController.text,
      },
    );

    if (response.statusCode == 200) {
      // Connexion réussie
      // Vous pouvez traiter la réponse ici selon vos besoins
    } else if (response.statusCode == 401) {
      // Identifiants invalides
    }
  }
  @override
  Widget build(BuildContext context) {
  return TextFieldContainer(
    
  child: TextFormField(
  
  decoration: InputDecoration(
  icon: Icon(
     icon,
     color: Colors.white,
  ),
  
  hintText: hintText,
  hintStyle: const TextStyle(fontFamily: 'OpenSans' , color: Colors.white),
  border: InputBorder.none),
  ),
  );
  }
  }