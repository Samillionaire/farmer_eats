import 'package:farmer_eats/auth_page.dart';
import 'package:farmer_eats/login.dart';
import 'package:farmer_eats/onboarding1.dart';
import 'package:farmer_eats/reset_password.dart';
import 'package:farmer_eats/signup/sign_up2.dart';
import 'package:farmer_eats/signup/signup_1.dart';
import 'package:farmer_eats/signup/signup_3.dart';
import 'package:farmer_eats/signup/signup_confirmation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'firstPage.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
// void main() {
//   runApp(const MyApp());
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
          primarySwatch: Colors.blue,
          appBarTheme: AppBarTheme(
            backgroundColor: Color(0xff181824),
          )
        //fontFamily: 'ProductSans',
      ),
      home :Onboarding1(),
    );
  }
}

