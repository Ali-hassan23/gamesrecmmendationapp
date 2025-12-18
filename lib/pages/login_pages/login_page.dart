// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, deprecated_member_use, prefer_const_constructors_in_immutables, use_build_context_synchronously, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
// import 'package:food/services/auth/auth_services.dart';
import 'package:gamesapp/components/button.dart';
import 'package:gamesapp/components/textfeild.dart';
import 'package:gamesapp/pages/main_screen.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;

  LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // void onLoginClick() async {
  //   final _authService = AuthServices();

  //   try {
  //     await _authService.signInWithEmailAndPassword(
  //         emailController.text, passwordController.text);
  //   } catch (e) {
  //     showDialog(
  //         context: context,
  //         builder: (context) => AlertDialog(
  //               title: Text("Error"),
  //               content: Text(e.toString()),
  //             ));
  //   }
  // }

  void onLoginClick() {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => MainScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_open,
              size: 90,
            ),
            SizedBox(height: 20),
            Text(
              "Game Social App",
              style: TextStyle(
                  color: Theme.of(context).colorScheme.inversePrimary,
                  fontSize: 25,
                  fontWeight: FontWeight.bold),
            ),
            MyTextField(
                controller: emailController,
                hintText: "Enter Email",
                onscureText: false),
            MyTextField(
                controller: passwordController,
                hintText: "Enter Password",
                onscureText: true),
            SizedBox(height: 15),
            MyButton(
              buttonText: "Login",
              onTap: onLoginClick,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Not a member ? ",
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontSize: 15),
                ),
                GestureDetector(
                  onTap: widget.onTap,
                  child: Text(
                    "Register Now",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.inversePrimary,
                        fontSize: 18),
                  ),
                )
              ],
            )
            // MyButton(buttonText: "Signup")
          ],
        ),
      ),
    );
  }
}
