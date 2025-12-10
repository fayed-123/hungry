import 'package:flutter/material.dart';

class CustomUserTextfeild extends StatelessWidget {
  const CustomUserTextfeild({super.key,
   required this.controller, required this.text, this.textInputType});
  final TextEditingController controller;
  final String text;
  final TextInputType? textInputType;

  @override
  Widget build(BuildContext context) {
    return  TextField(
              controller: controller,
              keyboardType: textInputType,
              cursorColor: Colors.white,
              cursorHeight: 20,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                
                labelText: text,
                labelStyle: TextStyle(color: Colors.white),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.white),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            )
        ;
  }
}