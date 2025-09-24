import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class Food extends StatelessWidget {
  String image;
  String name;
  int rate;
  double price;

  Food(this.image, this.name, this.rate, this.price, {super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(image, width: 138, height: 80),
        Text(name, style: TextStyle(color: Colors.black)),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...List.generate(rate, (index) {
              return Icon(Icons.star_rate, color: Colors.amber);
            }),
            ...List.generate(5 - rate, (index) {
              return Icon(Icons.star_rate);
            }),
          ],
        ),

        Text("\$$price"),
      ],
    );
  }
}
