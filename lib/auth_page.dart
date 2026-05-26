import 'package:farmer_eats/home_page.dart';
import 'package:farmer_eats/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),//checks if user is logged in or not
        builder: (context,snapshot){
          // user is logged in
          if(snapshot.hasData){
            return HomePage();
          }
          else{
            return Login();
          }
          // user is not logged in
        },
      ),
    );
  }
}
