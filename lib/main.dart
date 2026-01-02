
import 'package:apppliaction_with_amal/DashboardPage.dart';
import 'package:apppliaction_with_amal/FacePage.dart';
import 'package:apppliaction_with_amal/ForgetPasswordPage.dart';
import 'package:apppliaction_with_amal/MyApp.dart';
import 'package:apppliaction_with_amal/ProfilePage.dart';
import 'package:apppliaction_with_amal/WelcomeScreen.dart';
import 'package:apppliaction_with_amal/auth.dart';
import 'package:apppliaction_with_amal/fqa.dart';
import 'package:apppliaction_with_amal/langue.dart';
import 'package:apppliaction_with_amal/viewes/admin.dart';
import 'package:apppliaction_with_amal/viewes/intro.dart';
import 'package:apppliaction_with_amal/viewes/mypost.dart';
import 'package:apppliaction_with_amal/viewes/offre.dart';
import 'package:apppliaction_with_amal/viewes/pro.dart';
import 'package:flutter/material.dart';

import 'Pages/ChatPage.dart';
import 'Pages/Homee.dart';
import 'WelcomeScreen.dart';

import 'AboutUs.dart';
import 'anonce.dart';
import 'auth_path.dart';

import 'package:apppliaction_with_amal/My_Drawer_Header.dart';
import 'Home.dart';
import 'package:apppliaction_with_amal/Login_screen.dart';
import 'RecherchePage.dart';
import 'ProfilePage.dart';
import 'DashboardPage.dart';
import 'SettingsPage.dart';
import 'package:apppliaction_with_amal/RoundedButtonSignup.dart';
import 'googlefacebook.dart';
import 'UserPage.dart';
import 'auth_path.dart';
import 'FacePage.dart';
import 'Languages_screen.dart';
import 'CompanyPage.dart';
import 'CondidatPage.dart';
import 'ProfilPage.dart';

import 'Viewes/Home.dart';
import 'Viewes/AuthentificationScreen.dart';
import 'Viewes/job.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/ ',
        routes: {
          '/': (context) => OnboardingScreen(),
          '/second': (context) =>  LoginScreen(),
          '/home': (context) =>  HomePage(),
          '/aboute': (context) =>  AboutUs(),
          '/dash': (context) => DashboaredPage(),
          '/sett': (context) => const SettingsPage(),
          '/Signup': (context) => const SignupPage(),
          '/forg': (context) => const ForgotPasswordPage(),
          '/rech': (context) => const RecherchePage( ),
          '/chek': (context) => const UserPage( ),
          '/comp': (context) => const CompanyPage( ),
          '/cond': (context) => const CondidatPage(),
          '/auth': (context) => const AuthentificationScreen(),
          "/hommee": (context) => Homee(),
          "/profile": (context) => ProfilePage(),
          
           "/faq": (context) =>FAQPage(),
                     "/ad": (context) =>AdminPage(),

          "/wel": (context) =>WelcomeScreen(),
          "/pro": (context) =>pro(),
"/job": (context) =>job(),
"/off": (context) =>offre(),
"/mypost": (context) =>mypost(),
"/intro": (context) =>OnboardingScreen() ,


        });
  }
}
