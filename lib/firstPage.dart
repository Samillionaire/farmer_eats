import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding1.dart';

class Firstpage extends StatefulWidget{
  const Firstpage({super.key});
  @override
  State<Firstpage> createState()=> _FirstpageState();
}
class _FirstpageState extends State<Firstpage>{
  @override
  void initState(){
    Timer(
        Duration(seconds: 2),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>  Onboarding1()));
    }
    );
  }

  Widget build(BuildContext context){
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
              color: Color.fromRGBO(201, 239, 199, 1.0),
            child: Center(child: Image.asset('assets/images/farm black logo.png')),
          ),
          //Center(child: Text('FarmEats',style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),)),
        ],
      )
    );
  }
}
