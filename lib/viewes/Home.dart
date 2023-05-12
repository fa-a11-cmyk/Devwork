import 'package:flutter/material.dart';
import '../AboutUs.dart';
import '../DashboardPage.dart';
import '../My_Drawer_Header.dart';
import '../ProfilePage.dart';
import '../RecherchePage.dart';
import '../SettingsPage.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/services.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _homeState createState() => _homeState();
}

class _homeState extends State<Home> {
  var currentPage = DrawerSections.Dashboard;

  var listDropDown = [
    'profile',
    'dashboard',
    'search',
    'about_us',
    'settings',
  ];

  @override
  Widget build(BuildContext context) {
    var container;
    var currentPage;
    if (currentPage == DrawerSections.Profile) {
      container = ProfilePage();
    } else if (currentPage == DrawerSections.Dashboard) {
      container = DashboardPage();
    } else if (currentPage == DrawerSections.Search) {
      container = RecherchePage();
    } else if (currentPage == DrawerSections.About_us) {
      container = AboutUs();
   
    } else if (currentPage == DrawerSections.Settings) {
      container = SettingsPage();
    }
    return Scaffold(
      bottomNavigationBar:
          CurvedNavigationBar(backgroundColor: Colors.grey, items: [
        GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
            child: Icon(Icons.home)),
        GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/chek');
            },
            child: Icon(Icons.add)),
        GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/rech');
            },
            child: Icon(Icons.search)),
      ]),
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Text("Home"),
      ),
      body: ListView.builder(
          itemCount: 10,
          shrinkWrap: true,
          itemBuilder: (BuildContext context, int index) => Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 30.0),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SizedBox(height: 10),
                              Text('socité :  flesk \n'
                                  ' description de travail : developpeur back-end: laravel \n'
                                  'adresse: Monastir \n'
                                  'type de travail: CDD\n '),
                            ],
                          )
                        ],
                      ))))),
      drawer: Drawer(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: [
                MyHeaderDrawer(),
                MyDrawerList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget MyDrawerList() {
    return Container(
      padding: EdgeInsets.only(
        top: 15,
      ),
      child: Column(
        // shows the list of menu drawer
        children: listDropDown.map((e) {
          var currentPage;
          return menuItem(1, e);
        }).toList(),
      ),
    );
  }

  Widget menuItem(int? id, String? title) {
    return Material(
      // color: selected ? Colors.grey[300] : Colors.transparent,
      child: InkWell(
        onTap: () {
          if (id == 1) {
            Navigator.pop(context, '/aboute');
          } else if (id == 2) {
            Navigator.pop(context, '/');
          } else if (id == 3) {
            Navigator.pop(context, '/dash');
          } else if (id == 4) {
            Navigator.pop(context, '/sett');
          } else if (id == 5) {
            Navigator.pop(context, '/sett');
          } else if (id == 6) {
            Navigator.pop(context, '/sett');
          }
        },
        child: Padding(
          padding: EdgeInsets.all(15.0),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    child: Icon(
                      currentPage == DrawerSections.Profile
                          ? Icons.people_alt_outlined
                          : currentPage == DrawerSections.Dashboard
                              ? Icons.dashboard
                              : currentPage == DrawerSections.Search
                                  ? Icons.search
                                  : currentPage == DrawerSections.About_us
                                      ? Icons.info_outline
                                      : currentPage == DrawerSections.chat
                                          ? Icons.message_outlined
                                          : currentPage ==
                                                  DrawerSections.Settings
                                              ? Icons.settings_outlined
                                              : Icons.dangerous_rounded,
                      size: 20,
                      color: Colors.black,
                    ),
                  ),
                 Container(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/sett');
                      },
                      child: Text(
                        title ?? "",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    child: TextButton(
                      onPressed: () {
                        if (id == 1) {
                          Navigator.pop(context, '/aboute');
                        } else if (id == 2) {
                          Navigator.pop(context, '/dash');
                        } else if (id == 3) {
                          Navigator.pop(context, '/aboute');
                        } else if (id == 4) {
                          Navigator.pop(context, '/sett');
                        } else if (id == 5) {
                          Navigator.pop(context, '/sett');
                        } else if (id == 6) {
                          Navigator.pop(context, '/aboute');
                        }
                      },
                      child: Text(
                        title ?? "",
                        style: TextStyle(color: Colors.black, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum DrawerSections {
  Profile,
  Dashboard,
  Search,
  About_us,
  chat,
  Settings,
}
