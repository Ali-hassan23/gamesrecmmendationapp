// ignore_for_file: prefer_const_constructors, deprecated_member_use, use_build_context_synchronously, no_leading_underscores_for_local_identifiers

import 'package:flutter/material.dart';
// import 'package:food/services/auth/auth_services.dart';
import 'package:gamesapp/components/button.dart';
import 'package:gamesapp/components/textfeild.dart';

class RegisterPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  void register() {}

  // void register(BuildContext context) async {  // Pass BuildContext to register
  //   final _authservice = AuthServices();

  //   if (passwordController.text == confirmPasswordController.text) {
  //     try {
  //       await _authservice.signUpWithEmailAndPassword(
  //           emailController.text, passwordController.text);
  //     } catch (e) {
  //       showDialog(
  //           context: context,  // Use the passed BuildContext here
  //           builder: (context) => AlertDialog(
  //                 title: Text("Error"),
  //                 content: Text(e.toString()),
  //               ));
  //     }
  //   } else {
  //     showDialog(
  //         context: context,
  //         builder: (context) => AlertDialog(
  //               title: Text("Password Mismatch"),
  //               content: Text("Passwords do not match. Please try again."),
  //             ));
  //   }
  // }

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
              "Games Social App",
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
            MyTextField(
                controller: confirmPasswordController,
                hintText: "Confirm Password",
                onscureText: true),
            SizedBox(height: 15),
            MyButton(
              buttonText: "SignUp",
              onTap: () => register(),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account ? ",
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.inversePrimary,
                      fontSize: 15),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Login",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.inversePrimary,
                        fontSize: 18),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
