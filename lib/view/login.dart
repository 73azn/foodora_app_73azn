import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/controllers/authTab.dart';
import 'package:foodora_app_73azn/screens/home_page_screen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Form(
      key: AuthTabControllers.loginKey,
      child: Column(
        spacing: 20,
        children: [
          TextFormField(decoration: InputDecoration(hint: Text("Email"))),
          TextFormField(decoration: InputDecoration(hint: Text("Password"))),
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
              child: Text("Log in", style: TextStyle(color: Colors.white)),
            ),
          ),
          Text(
            "Forget Password?",
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
