import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../forgot_password.dart';

class Passwordd extends StatefulWidget {
  Passwordd({super.key,required this.hintText, required this.obscureText});
  final String hintText;
  final bool obscureText;

  @override
  State<Passwordd> createState() => _PassworddState();
}

class _PassworddState extends State<Passwordd> {
  final  passwordController = TextEditingController();

  bool _isNotValidate = false;

  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 30.0),
      child: TextField(

        controller: passwordController,
        textInputAction: TextInputAction.next,
        autofocus: false,
        obscureText: true,
        decoration: InputDecoration(
          errorText: _isNotValidate ? 'Enter Proper Info' : null,
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey,width: 0.0)

          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          hintText: widget.hintText,
          hintStyle: TextStyle(color: Colors.black12),
          prefixIcon: Icon(Icons.lock_outline),
          prefixIconColor: Colors.black,
          fillColor: Colors.grey.shade200,
          // Background color
          filled: true, // Enable the fill color
        ),
      ),
    );
  }
}
