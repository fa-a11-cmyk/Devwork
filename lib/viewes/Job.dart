import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

class job extends StatefulWidget {
  const job({Key? key}) : super(key: key);

  @override
  _jobState createState() => _jobState();
}

class _jobState extends State<job> {
  int likesCount = 0;

  void incrementLikes() {
    setState(() {
      likesCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.white,
        items: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.home, color: Color(0xff6a22ff)),
                  onPressed: () {
                                Navigator.pushNamed(context, '/home');

                  },
                ),
                Text('Home'),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/cond');
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.add_box_outlined, color: Color(0xff6a22ff)),
                  onPressed: () {
                                 Navigator.pushNamed(context, '/cond');

                  },
                ),
                Text('Add post'),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/hommee');
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.chat, color: Color(0xff6a22ff)),
                  onPressed: () {
                  },
                ),
                Text('chat'),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            child: Stack(
              children: [
                Image.asset(
                  'img/img40.jpg',
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Discover the latest job offers',
                        style: TextStyle(
                          color: Color(0xff6a22ff),
                          fontSize:25,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Recherche...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5, // Nombre de publications
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage('url_de_l_image_du_profil'),
                  ),
                  title: Text('Nom de l\'utilisateur'),
                  subtitle: Text('Contenu de la publication'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.favorite, color: Colors.grey),
                        onPressed: incrementLikes,
                      ),
                      Text('Likes: $likesCount'),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class AnnoncePage extends StatefulWidget {
  @override
  _AnnoncePageState createState() => _AnnoncePageState();
}

class _AnnoncePageState extends State<AnnoncePage> {
  int likesCount = 0;
  int commentsCount = 0;

  void incrementLikes() {
    setState(() {
      likesCount++;
    });
  }

  void incrementComments() {
    setState(() {
      commentsCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Annonce'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Annonce publiée',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.thumb_up),
                  onPressed: incrementLikes,
                ),
                Text('Likes: $likesCount'),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.comment),
                  onPressed: incrementComments,
                ),
                Text('Comments: $commentsCount'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
