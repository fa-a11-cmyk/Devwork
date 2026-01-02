

import 'package:apppliaction_with_amal/ProfilPage.dart';
import 'package:apppliaction_with_amal/WelcomeScreen.dart';
import 'package:flutter/material.dart';

import '../SettingsPage.dart';
import 'mypost.dart';

class pro extends StatefulWidget {

  @override
  _proState createState() => _proState();
}

class _proState extends State<pro> {
  String userEmail = ''; // Adresse e-mail récupérée de la base de données

  // Fonction pour récupérer l'adresse e-mail à partir de la base de données
  Future<String> getUserEmailFromDatabase() async {
    // Logique pour récupérer l'adresse e-mail de l'utilisateur depuis la base de données
    // Remplacez cette logique par votre propre méthode de récupération des données de la base de données
    await Future.delayed(Duration(seconds: 2)); // Simulation d'une requête asynchrone
    return 'example@example.com'; // Adresse e-mail fictive pour l'exemple
  }

  @override
  void initState() {
    super.initState();
    getUserEmailFromDatabase().then((email) {
      setState(() {
        userEmail = email;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 246, 245, 247),
        title: Row(
          children: [
            Image.asset(
              'img/dd.png',
              width: 80.0,
              height: 80.0,
            ),
          ],
        ),
        actions: [
        
             Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Color(0xff6a22ff)),
                  onPressed: () {
                                Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(),
                ),
              );

                  },
                ),
             
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.logout_rounded, color: Color(0xff6a22ff)),
                  onPressed: () {
                                                   Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WelcomeScreen(),
                ),
              );

                  },
                ),
               
              ],
            ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/profile_image.png'),
            ),
            SizedBox(height: 16.0),
            Text(
              'Adresse e-mail : $userEmail',
              style: TextStyle(fontSize: 18.0),
            ),
            SizedBox(height: 20.0),
          
            Card(
              elevation: 4.0,
              child: ListTile(
                leading: Icon(Icons.save_as,color: Color(0xff6a22ff),size: 20.0,),
                title: Text('Mypost',style: TextStyle(
               
                fontSize: 22, fontFamily: 'serif',
                fontWeight: FontWeight.bold,
              ),),
                subtitle: Text('View your posts'),
                trailing: Icon(Icons.arrow_forward,color: Color(0xff6a22ff),),
                onTap: () {
                          Navigator.pushNamed(context, '/mypost');


              
                },
              ),
            ),

               
             
             
            
          Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.settings, color: Color(0xff6a22ff),size: 20.0,),
                  onPressed: () {
                   Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(),
                ),
              );
                  },
                ),
                Text('Setting',   style: TextStyle(
               
                fontSize: 22, fontFamily: 'serif',
                fontWeight: FontWeight.bold,
              ),),
              ],
            ),
       ] ))    
      
    );
  }
}
