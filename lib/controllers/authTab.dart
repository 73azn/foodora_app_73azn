import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/view/login.dart';
import 'package:foodora_app_73azn/view/signup.dart';

abstract class AuthTabControllers {
  static TabController? tab;
  static TextEditingController login = TextEditingController();
  static TextEditingController signup = TextEditingController();

  // this is for the keys for the login and sign up forms
  static GlobalKey loginKey = GlobalKey<FormState>();
  static GlobalKey signUpKey = GlobalKey<FormState>();

  //stored as view not widgets or screen
  static List<Widget> views = [Login(), Signup()];
}
