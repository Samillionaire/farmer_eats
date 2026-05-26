import 'package:farmer_eats/login.dart';
import 'package:flutter/material.dart';

import '../forgot_password.dart';

class SignupConfirmation extends StatefulWidget {
  const SignupConfirmation({super.key});

  @override
  State<SignupConfirmation> createState() => _SignupConfirmationState();
}

class _SignupConfirmationState extends State<SignupConfirmation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 200,),
          Image.asset('assets/images/tickSign_logo.png',height: 80,),
          SizedBox(
            height: 20,
          ),
          Text(
            "You're all done!",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20.0,right: 15),
            child: Text(
                "Hang tight!  We are currently reviewing your account and ",style: TextStyle(color: Colors.grey,fontSize: 13),),
          ),Padding(
            padding: const EdgeInsets.only(left: 20.0,right: 15),
            child: Text(
                "will follow up with you in 2-3 business days. In the",style: TextStyle(color: Colors.grey,fontSize: 13),),
          ),Padding(
            padding: const EdgeInsets.only(left: 20.0,right: 15),
            child: Text(
                "meantime, you can setup your inventory.",style: TextStyle(color: Colors.grey,fontSize: 13),),
          ),
          SizedBox(
            height: 275,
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
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => Login()));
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
        ],
      ),
    );
  }
}
