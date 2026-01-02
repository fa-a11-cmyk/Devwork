/*import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

  class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
  }

  class _ProfilePageState extends State<ProfilePage> {
  File? _image;
  final picker = ImagePicker();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  Future getImage() async {
  final pickedFile = await picker.getImage(source: ImageSource.gallery);

  setState(() {
  if (pickedFile != null) {
  _image = File(pickedFile.path);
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
  appBar: AppBar(
  title: Text('Profile'),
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
  backgroundImage: _image != null
  ? FileImage(_image!)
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
  ),
  ),
  ],
  ),
  ),
  );
  }
  }*/