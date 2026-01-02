import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
final GoogleSignIn _googleSignIn = GoogleSignIn();
final FacebookAuth _facebookAuth = FacebookAuth.instance;

Future<void> signInWithGoogle() async {
  try {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    final GoogleSignInAuthentication googleAuth =
    await googleUser!.authentication;

    // Effectuez ici la logique de connexion avec le backend ou enregistrez les informations de l'utilisateur dans votre application.
  } catch (error) {
    // Gérez les erreurs ici.
  }
}

Future<void> signInWithFacebook() async {
  try {
    final LoginResult result = await _facebookAuth.login();

    // Effectuez ici la logique de connexion avec le backend ou enregistrez les informations de l'utilisateur dans votre application.
  } catch (error) {
    // Gérez les erreurs ici.
  }
}
