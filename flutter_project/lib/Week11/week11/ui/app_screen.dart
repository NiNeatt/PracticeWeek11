import 'package:flutter/material.dart';
import 'package:moduleandform/Week11/week11/ui/scores_screen.dart';
import 'auth_screen.dart';
 
enum AuthState { loggedIn, loggedOut } 
class AppScreen extends StatefulWidget {
  const AppScreen({super.key});

  @override
  State<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends State<AppScreen> {
  AuthState authState = AuthState.loggedOut;

  void onLogin()  {
       setState(() {
        authState = AuthState.loggedIn;
       });
  }

  void onLogout() {
    setState(() {
      authState = AuthState.loggedOut;
    });
  }

  Widget get content {

    // if logged in -> Display ScoresScreen

    // otherwise -> DisplayAuthScreen
    //return AuthScreen(onLogin: onLogin);
    if (authState == AuthState.loggedIn) {
      return ScoresScreen(onLogout: onLogout);
    } else {
      return AuthScreen(onLogin: onLogin);
    }

  }

  @override
  Widget build(BuildContext context) {
    return content;
  }
}
