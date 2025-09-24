import 'package:flutter/material.dart';
import 'package:foodora_app_73azn/theme.dart';

class Catagory extends StatefulWidget {
  final String image;
  final Text label;

  const Catagory({super.key, required this.image, required this.label});

  @override
  State<Catagory> createState() => _CatagoryState();
}

class _CatagoryState extends State<Catagory> {
  bool selected = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(widget.image, color: Colors.black),
        widget.label,
      ],
    );
  }
}
