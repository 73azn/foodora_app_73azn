import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/controllers/authTab.dart';
import 'package:foodora_app_73azn/screens/home_page_screen.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: AuthTabControllers.signUpKey,
      child: Column(
        spacing: 20,
        children: [
          TextFormField(decoration: InputDecoration(hint: Text("Email"))),
          TextFormField(decoration: InputDecoration(hint: Text("Password"))),
          TextFormField(
            decoration: InputDecoration(hint: Text("Confirm Password")),
          ),
          SizedBox(),
          Container(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePageScreen()),
                );
              },
              child: Text("Sign up", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
