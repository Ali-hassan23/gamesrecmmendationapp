// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool onscureText;

  const MyTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.onscureText,
  });

  @override
  Widget build(BuildContext context) {
    // Get the color from the theme

    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 8, 25, 8),
      child: TextField(
        controller: controller,
        obscureText: onscureText,
        style: TextStyle(
          color: Theme.of(context).colorScheme.inversePrimary,
          fontSize: 19
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.inversePrimary,
            fontSize: 17
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
