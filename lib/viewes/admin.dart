import 'package:flutter/material.dart';

class User {
  final String id;
  late final String username;
  late final String email;

  User({
    required this.id,
    required this.username,
    required this.email,
  });
}

class AdminPage extends StatefulWidget {
  @override
  _AdminPageState createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  List<User> _users = [
    User(id: '1', username: 'john.doe', email: 'john.doe@example.com'),
    User(id: '2', username: 'jane.smith', email: 'jane.smith@example.com'),
    User(id: '3', username: 'mark.johnson', email: 'mark.johnson@example.com'),
  ];

  void _addUser(String username, String email) {
    User newUser = User(
      id: DateTime.now().toString(),
      username: username,
      email: email,
    );

    setState(() {
      _users.add(newUser);
    });
  }

  void _deleteUser(String id) {
    setState(() {
      _users.removeWhere((user) => user.id == id);
    });
  }

  void _editUser(String id, String newUsername, String newEmail) {
    setState(() {
      User user = _users.firstWhere((user) => user.id == id);
      user.username = newUsername;
      user.email = newEmail;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xff6a22ff),
        title: Text(
          'Administrator',
          style: TextStyle(
            color: Color(0xffffffff),
            fontSize: 22,
            fontFamily: 'serif',
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: <Widget>[],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20.0),
        itemCount: _users.length,
        itemBuilder: (BuildContext context, int index) {
          User user = _users[index];
          return UserCard(
            key: ValueKey(user.id),
            user: user,
            onDelete: () => _deleteUser(user.id),
            onEdit: (newUsername, newEmail) =>
                _editUser(user.id, newUsername, newEmail),
          );
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              _showAddUserDialog();
            },
            child: Icon(Icons.add),
            backgroundColor: Color(0xff6a22ff),
          ),
          SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () {
                  Navigator.pushNamed(context, '/dash');
            },
            child: Icon(Icons.dashboard),
            backgroundColor: Color(0xff6a22ff),
          ),
        ],
      ),
    );
  }

  void _showAddUserDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String username;
        String email;

        return AlertDialog(
          title: Text('Add User'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(labelText: 'Username'),
                onChanged: (value) {
                  username = value;
                },
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Email'),
                onChanged: (value) {
                  email = value;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                //_addUser(username, email);
                Navigator.of(context).pop();
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
}

class UserCard extends StatelessWidget {
  final User user;
  final VoidCallback onDelete;
  final Function(String, String) onEdit;

  UserCard({
    required Key key,
    required this.user,
    required this.onDelete,
    required this.onEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text(user.username),
        subtitle: Text(user.email),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(Icons.edit),
              onPressed: () {
                _showEditUserDialog(context);
              },
            ),
            IconButton(
              icon: Icon(Icons.delete),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }

  void _showEditUserDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String newUsername = user.username;
        String newEmail = user.email;

        return AlertDialog(
          title: Text('Edit User'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(labelText: 'Username'),
                onChanged: (value) {
                  newUsername = value;
                },
              ),
              TextField(
                decoration: InputDecoration(labelText: 'Email'),
                onChanged: (value) {
                  newEmail = value;
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                onEdit(newUsername, newEmail);
                Navigator.of(context).pop();
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
