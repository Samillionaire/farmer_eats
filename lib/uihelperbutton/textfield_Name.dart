import 'package:flutter/material.dart';

class TextfieldName extends StatelessWidget {
  const TextfieldName({super.key,required this.Image, required this.hintText,required this.controller});
  final String hintText;
  final Image;
  final controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 30.0),
      child: TextField(

        //controller: emailController,
        style: TextStyle(color: Colors.black),
        textInputAction: TextInputAction.next,
        autofocus: false,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey,width: 0.0)

          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.black12),
          prefixIcon: SizedBox(
            width: 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //Image.asset('assets/images/Group 54@2x.png', width: 20),
                Image
              ],
            ),
          ),
          fillColor: Colors.grey.shade200,
          // Background color
          filled: true, // Enable the fill color
        ),
      ),
    );
  }
}
