import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Home',
          style: TextStyle(
            color: Color(0xff6a22ff),
            fontSize: 22,
            fontFamily: 'serif',
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor:                Color(0xffd6eaf2),

        bottom: PreferredSize(
          preferredSize: Size.fromHeight(4.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
              color: Color(0xffd6eaf2),
                width: 2.0,
              ),
            ),
          ),
        ),
      ),
      body: Container(
        padding: EdgeInsets.all(30.0),
        child: GridView.count(
          crossAxisCount: 2,
          children: <Widget>[
            Card(
              color: Color(0xff9f9fbc),
              margin: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/dash');
                },
                splashColor: Colors.amber,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.dashboard_customize,
                        size: 70.0,
                      ),
                      Text('Dashboard')
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xff94c7cb),
              margin: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/aboute');
                },
                splashColor: Colors.amber,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.group_work,
                        size: 70.0,
                      ),
                      Text('AboutUs')
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xff9a32cd),
              margin: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/faq');
                },
                splashColor: Colors.amber,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.question_answer_rounded,
                        size: 70.0,
                      ),
                      Text('FAQ')
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xfff1bdb0),
              margin: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/job');
                },
                splashColor: Colors.amber,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.developer_mode,
                        size: 70.0,
                      ),
                      Text('Claimant')
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xffd6eaf2),
              margin: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {                  Navigator.pushNamed(context, '/ad');
},
                splashColor: Colors.amber,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.leaderboard,
                        size: 70.0,
                      ),
                      Text('Administrator')
                    ],
                  ),
                ),
              ),
            ),
            Card(
              color: Color(0xff6a22ff),
              margin: EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/off');
                },
                splashColor: Color.fromARGB(255, 228, 208, 149),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.work,
                        size: 70.0,
                      ),
                      Text('Company')
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        height: 150.0,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'img/gg.gif',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'You deserve a job that loves you back',
                    style: TextStyle(
                      color: Color(0xff6a22ff),
                      fontSize: 25,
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
    );
  }
}
