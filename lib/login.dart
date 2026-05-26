import 'package:farmer_eats/auth_service.dart';
import 'package:farmer_eats/forgot_password.dart';
import 'package:farmer_eats/signup/signup_1.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'nextScreen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isNotValidate = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signUserIn() async {
    showDialog(
        context: context,
        builder: (context) {
          return Center(
            child: CircularProgressIndicator(),
          );
        });

    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text, password: passwordController.text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 30.0, top: 40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FarmerEats',
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(
                height: 80,
              ),
              Text(
                'Welcome back!',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  Text(
                    'New here?',
                    style: TextStyle(color: Colors.grey),
                  ),
                  GestureDetector(
                    onTap: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>Signup1()));
                    },
                    child: Text(
                      '  Create account',
                      style: TextStyle(
                        color: Color(0xffD5715B),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 60,
              ),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  controller: emailController,
                  style: TextStyle(color: Colors.black),
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    hintText: "Email Address",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: SizedBox(
                      width: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/Vector@2x.png', width: 20),
                        ],
                      ),
                    ),
                    fillColor: Colors.grey.shade200,
                    // Background color
                    filled: true, // Enable the fill color
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 30.0),
                child: TextField(
                  controller: passwordController,
                  textInputAction: TextInputAction.next,
                  autofocus: false,
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    errorText: _isNotValidate ? 'Enter Proper Info' : null,
                    hintText: "Password",
                    hintStyle: TextStyle(color: Colors.black12),
                    prefixIcon: Icon(Icons.lock_outline),
                    prefixIconColor: Colors.black,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: TextButton(
                        onPressed: () {
                          // Forgot password action
                        },
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ForgotPassword()));
                          },
                          child: Text('Forgot?',
                              style: TextStyle(color: Color(0xffD5715B))),
                        ),
                      ),
                    ),
                    fillColor: Colors.grey.shade200,
                    // Background color
                    filled: true, // Enable the fill color
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Container(
                width: 325,
                height: 45,
                decoration: BoxDecoration(
                  color: Color(0xffD5715B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      // Navigator.pushReplacement(context,
                      //     MaterialPageRoute(builder: (_) => ForgotPassword()));
                    },
                    child: Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 138.0),
                child: Text(
                  'or login with',
                  style: TextStyle(color: Colors.grey, fontSize: 10),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      User? user = await AuthService().signInWithGoogle();
                      if (user != null) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => NextScreen(user: user)),
                        );
                      } else {
                        print('Google sign-in was canceled or failed');
                      }
                    },

                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      height: 50,
                      width: 90,
                      child: Image.asset('assets/images/icons8-google 1.png'),
                    ),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    height: 50,
                    width: 90,
                    child: Image.asset('assets/images/icons8-apple-logo 1.png'),
                  ),
                  SizedBox(
                    width: 30,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    height: 50,
                    width: 90,
                    child: Image.asset('assets/images/facebooklogo.png'),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
