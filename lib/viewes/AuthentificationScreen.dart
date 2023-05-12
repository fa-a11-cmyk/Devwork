

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

class AuthentificationScreen extends StatefulWidget {
  const AuthentificationScreen({Key? key}) : super(key: key);

  @override
  authentificationscreenState createState() => authentificationscreenState();
}

class authentificationscreenState extends State<AuthentificationScreen> {
  bool canauthentificate = false;
  bool didauthentificate = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color.fromARGB(255, 124, 241, 222), 
  
             
      body: Center(
        
          child: TextButton(
        onPressed: _authentificate,
        child: Text(!canauthentificate
            ? 'Biometrics Not avaible!! '
            : didauthentificate
                ? ' Authentificated'
                : 'Please Unlock with biometrics',
                     style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'serif',
                                fontSize:20,
                                fontWeight: FontWeight.w600),),
      )
      ),
      
    );
  }

  _authentificate() async {
    try {
      final LocalAuthentication auth = LocalAuthentication();
      final bool canauthentificatewithBiometrics =
          await auth.canCheckBiometrics;
      canauthentificate =
          canauthentificatewithBiometrics || await auth.isDeviceSupported();
      if (!canauthentificate) {
        return;
      }
      setState(() {
        canauthentificate = canauthentificate;
      });
      didauthentificate = await auth.authenticate(
          localizedReason: " please authentificate to goto next screen",
          options: const AuthenticationOptions(biometricOnly: true));
      setState(() {});
      if (didauthentificate) {
        Navigator.pushNamed(context, '/home');
      }
    } on PlatformException catch (e) {
      print(e);
    }
  }
}
