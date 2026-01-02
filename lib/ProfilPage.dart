import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  FileImage? image;
  final picker = ImagePicker();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  Future getImage() async {
    final pickedFile = await picker.getImage(source: ImageSource.gallery);

    setState(() {
      if (pickedFile != null) {
        image = FileImage(File(pickedFile.path));
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight * 1.5),
        child: Container(
          decoration: BoxDecoration(
            color:  Color(0xff6a22ff),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(320.0),
              bottomRight: Radius.circular(320.0),
              topLeft: Radius.circular(320.0),
              topRight: Radius.circular(320.0),
            ),
            border: Border.all(
              color: Color.fromARGB(255, 252, 246, 244),
              width: 4.0,
            ),
          ),
          child: AppBar(
            title: Row(children: [
              SizedBox(
                height: 40.0,
                child: Image.asset(
                  'img/dd.png',
                  width: 150.0,
                  height: 100.0,
                ),
              ),
              SizedBox(
                height:20.0,
                child: Text(
                  'profile',
                  style: TextStyle(
                    color: Color.fromARGB(255, 252, 249, 248),
                    fontSize: 15,
                    fontFamily: 'serif',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ]),
            elevation: 0.0,
            backgroundColor: Color.fromARGB(0, 235, 244, 245),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: GestureDetector(
                onTap: getImage,
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: image != null
                      ? Image(image: image!).image
                      : AssetImage('img/avat.png'),
                ),
              ),
            ),
            SizedBox(height: 16.0),
            Text(
              'Change Name',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Enter your new name',
              ),
            ),
            SizedBox(height: 16.0),
            Text(
              'Change Password',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                hintText: 'Enter your new password',
              ),
            ),
            SizedBox(height: 16.0),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Save name and password logic here
                  String newName = _nameController.text;
                  String newPassword = _passwordController.text;
                  // Implement your logic for saving the new name and password
                },
                child: Text('Save Changes'),
               style: ElevatedButton.styleFrom(
    primary: Color(0xFF6A22FF),
  ),),
            ),
          ],
        ),
      ),
    );
  }
}
