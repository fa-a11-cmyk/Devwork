import 'package:flutter/material.dart';

class AnnoncePage extends StatefulWidget {
  const AnnoncePage({super.key});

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



