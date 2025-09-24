import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:foodora_app_73azn/widget/catagory.dart';
import 'package:foodora_app_73azn/widget/food.dart';

abstract class ItemsController {
  static int cur = 0;
  static List<Catagory> catagoryes = [
    Catagory(image: "assets/img/burger.png", label: Text("burger")),
    Catagory(image: "assets/img/pizza.png", label: Text("pizza")),
    Catagory(image: "assets/img/chicken.png", label: Text("chicken")),
  ];

  static List<List<Food>> food = [
    [
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
      Food("assets/img/zinger.png", "zinger box", 2, 12),
    ],
    [
      Food("assets/img/pizza1.png", "zinger box", 3, 12),
      Food("assets/img/pizza1.png", "zinger box", 3, 12),
    ],
    [Food("assets/img/zinger.png", "zinger box", 4, 12)],
  ];

  static List<Text> title = [
    Text("Burger", style: TextStyle(fontSize: 20)),
    Text("Pizza", style: TextStyle(fontSize: 20)),
    Text("Chicken", style: TextStyle(fontSize: 20)),
  ];

  static int curFood = 0;
}
