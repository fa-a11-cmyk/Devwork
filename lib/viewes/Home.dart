import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import '../AboutUs.dart';
import '../DashboardPage.dart';
import '../My_Drawer_Header.dart';
import '../Pages/Homee.dart';
import '../ProfilPage.dart';
import '../ProfilePage.dart';
import '../RecherchePage.dart';
import '../SettingsPage.dart';
import '../fqa.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _homeState createState() => _homeState();
}
class _homeState extends State<Home> {
  int likesCount = 0;
  int likes =0;
  int commentsCount = 0;
  bool showDetails = false;
  bool showDetail = false;

  void incrementLikes() {
    setState(() {
      likesCount++;
    });
  }
  void incrementLike() {
    setState(() {
      likes++;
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
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.grey,
        items: [
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
            child: Icon(Icons.home),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/chek');
            },
            child: Icon(Icons.add),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/rech');
            },
            child: Icon(Icons.search),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/rech');
            },
            child: Icon(Icons.notification_add),
          ),
        ],
      ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight * 1.5),
        child: Container(
          decoration: BoxDecoration(
            color:  Color.fromARGB(195, 93, 201, 183),
            border: Border.all(
              color: Color.fromARGB(52, 0, 0, 0),
              width: 4.0,
            ),
          ),
          child: AppBar(
            title: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
              SizedBox(
                height: 40.0,
                child: Image.asset(
                  'img/dd.png',
                  width: 150.0,
                  height: 100.0,
                ),
              ),
            ]),
            elevation: 0.0,
            backgroundColor: Color.fromARGB(0, 235, 244, 245),
          ),
        ),
      ),
      drawer: MyDrawer(),
       body: ListView.builder(
                itemCount: 10,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) => Container(
                    width: MediaQuery.of(context).size.width,
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.0, vertical: 30.0),
                    child: Card(
                        elevation: 5.0,
                        color: Color(0xff5dc9b7),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Container(
                            width: MediaQuery.of(context).size.width,
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 10.0),
                            child:
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                            children:[
                         Text(
                            'socité : flesk \n'
                                'description de travail : developpeur back-end: \n laravel \n'
                                'adresse: Monastir \n'
                                'type de travail: CDD\n ',
                          ),])))))
      /*body: SingleChildScrollView(
        child: Column(
          children:[
           Row(
          children: [
            Card(
              elevation: 5.0,
              color: const Color(0xff5dc9b7),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Container(
                width: 500.0, // Set the desired width
                height: 400.0, // Set the desired height
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Column(
                  children: <Widget>[
                    SizedBox(
                      width: 100.0,
                      height: 100.0,
                      child: Image.asset('img/d.png'),
                    ),
                    Container(
                      alignment: Alignment.center,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            showDetail = !showDetail;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white24,
                        ),
                        child: Text('Learn More'),
                      ),
                    ),
                    Container(
                      child: Visibility(
                        visible: showDetail,
                        child: Container(
                          child: Text(
                            'socité : flesk \n'
                                'description de travail : developpeur back-end: \n laravel \n'
                                'adresse: Monastir \n'
                                'type de travail: CDD\n ',
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: Icon(Icons.favorite, color: Colors.red),
                          onPressed: incrementLikes,
                        ),
                        Text('Likes: $likesCount'),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
           /* Card(
              elevation: 5.0,
              color: const Color(0xff74948f),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Container(
                width: 150.0, // Set the desired width
                height: 350.0, // Set the desired height
                padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Row(
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        SizedBox(
                          width: 100.0,
                          height: 100.0,
                          child: Image.asset('img/d.png'),
                        ),
                        Container(
                          alignment: Alignment.center,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                showDetails = !showDetails;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white24,
                            ),
                            child: Text('Learn More'),
                          ),
                        ),
                        Container(
                          child: Visibility(
                            visible: showDetails,
                            child: Container(
                              child: Text(
                                'Name: Davide\n'
                                    'email: david@yahoo.com \n'
                                    'phone: +3377755844\n'
                                    'country: France\n'
                                    'Framework: springbout\n',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: Icon(Icons.favorite, color: Colors.red),
                              onPressed: incrementLike,
                            ),
                            Text('Likes: $likes'),
                          ],
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  ],
                ),
              ),
            ),*/
          ],
        ),
            SizedBox(height: 20.0,),
            Row(
              children: [
               /* Card(
                  elevation: 5.0,
                  color: const Color(0xff8faba7),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Container(
                    width:300.0, // Set the desired width
                    height: 400.0, // Set the desired height
                    padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                    child: Column(
                      children: <Widget>[
                        SizedBox(
                          width: 100.0,
                          height: 100.0,
                          child: Image.asset('img/d.png'),
                        ),
                        Container(
                          alignment: Alignment.center,
                          child: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                showDetail = !showDetail;
                              });
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white24,
                            ),
                            child: Text('Learn More'),
                          ),
                        ),
                        Container(
                          child: Visibility(
                            visible: showDetail,
                            child: Container(
                              child: Text(
                                'socité : Enano-Tech \n'
                                    'description de travail : developpeur back-end: \n java \n'
                                    'adresse: Monastir \n'
                                    'type de travail: CDD\n ',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: Icon(Icons.favorite, color: Colors.red),
                              onPressed: incrementLikes,
                            ),
                            Text('Likes: $likesCount'),
                          ],
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),*/
                Card(
                  elevation: 5.0,
                  color: const Color(0xffb1dad4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Container(
                    width: 500.0, // Set the desired width
                    height: 400.0, // Set the desired height
                    padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                    child: Row(
                      children: <Widget>[
                        Column(
                          children: <Widget>[
                            SizedBox(
                              width: 100.0,
                              height: 100.0,
                              child: Image.asset('img/d.png'),
                            ),
                            Container(
                              alignment: Alignment.center,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    showDetails = !showDetails;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white24,
                                ),
                                child: Text('Learn More'),
                              ),
                            ),
                            Container(
                              child: Visibility(
                                visible: showDetails,
                                child: Container(
                                  child: Text(
                                    'Name: Joen\n'
                                        'email: Joen1@yahoo.com \n'
                                        'phone: +1577755844\n'
                                        'country: Italie\n'
                                        'Framework: laravel\n',
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.favorite, color: Colors.red),
                                  onPressed: incrementLike,
                                ),
                                Text('Likes: $likes'),
                              ],
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ]

    )  ),*/

    );
  }
}

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: <Widget>[
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text('John Doe'),
              accountEmail: Text('johndoe@example.com'),
              decoration: BoxDecoration(
                color: Color(0xb5000000),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('img/avat.png'),
              ),
            ),
            decoration: BoxDecoration(
              color: Color(0xfff4fcf8),
            ),
          ),
          ListTile(
            title: Text(
              'AboutUs',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.group_work),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AboutUs(),
                ),
              );
            },
          ),
          ListTile(
            title: Text(
              'Chat',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.chat_outlined),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Homee(),
                ),
              );
            },
          ),
          ListTile(
            title: Text(
              'Setting',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.settings),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SettingsPage(),
                ),
              );
            },
          ),
          ListTile(
            title: Text(
              'Dashboard',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.dashboard_outlined),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DashboaredPage(),
                ),
              );
            },
          ),
          ListTile(
            title: Text(
              'Profile',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.account_circle_sharp),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(),
                ),
              );
            },
          ),
          ListTile(
            title: Text(
              'FQA',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.question_answer_rounded),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FAQPage(),
                ),
              );
            },
          ),
          ListTile(
            title: Text(
              'Déconnexion',
              style: TextStyle(color: Colors.black87, fontSize: 18),
            ),
            leading: Icon(Icons.logout),
            onTap: () {
              Navigator.pushNamed(context, '/wel');
            },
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
