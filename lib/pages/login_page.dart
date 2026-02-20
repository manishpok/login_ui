import 'package:authentication_practice/components/my_button.dart';
import 'package:authentication_practice/components/my_square_box.dart';
import 'package:authentication_practice/components/my_text_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  //get the access of the controller

  final userLogInController = TextEditingController();
  final userPasswordController = TextEditingController();

  void userLogIn() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),
              //ICONS
              Icon(Icons.lock, size: 100),

              //TEXT "WELCOME BACK YOU'VE BEEN MISSED !"
              const SizedBox(height: 50),
              Text(
                "Welcome back you\'ve been missed",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
              ),

              const SizedBox(height: 25),

              //USER LOGIN
              MyTextField(
                obscureText: false,
                hintText: "Username",
                controller: userLogInController,
              ),

              const SizedBox(height: 10),

              //password
              MyTextField(
                obscureText: true,
                hintText: "Password",
                controller: userPasswordController,
              ),

              const SizedBox(height: 10),

              //TEXT "forget password"
              Padding(
                padding: const EdgeInsets.only(right: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Forget Password?",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              //sign in button
              MyButton(onTab: userLogIn),

              const SizedBox(height: 50),

              //or countine with text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.grey.shade400,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "Or continue with",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),

                    Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              //google + apple button
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //google button
                  MySquareBox(imagePath: "lib/images/apple.png"),

                  const SizedBox(width: 4),

                  //apple button
                  MySquareBox(imagePath: "lib/images/google.png"),
                ],
              ),
              const SizedBox(height: 10),

              //text not a member register now
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Not a member?",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  const SizedBox(width: 4),
                  Text("Register Now", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
