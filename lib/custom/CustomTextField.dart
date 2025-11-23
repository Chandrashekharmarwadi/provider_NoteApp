import 'package:flutter/material.dart';

class customTextfield extends StatelessWidget {
  TextEditingController controller;
  bool toHide;
  String text;
   customTextfield({super.key,required this.controller,required this.text,required this.toHide});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25,vertical: 15),
      child: TextField(
        controller: controller,
        obscureText: toHide,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          hintText: text,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(9)
          )
        ),
      ),
    );
  }
}
