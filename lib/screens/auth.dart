import 'package:firebase_auth/firebase_auth.dart' as Auth;
import 'package:flutter/material.dart';
import 'package:gaybi/screens/expense_tracker.dart';
import 'package:gaybi/screens/sign_in.dart';

class Auth_screen extends StatelessWidget {
  const Auth_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: home_screen());
  }
}

class home_screen extends StatelessWidget {
  const home_screen({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Auth.FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData ) {
          return HomeScreen1();
        } else {
          return Scaffold(body: SignInScreen()
          );
        }
      },
    );
  }
}
