// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sakina_app/class/elements.dart';

class Button extends StatelessWidget {
  final Elements elements;
  const Button({super.key, required this.elements});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: 80,
      decoration: BoxDecoration(
        color: elements.backgroundcolor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(elements.image, style: TextStyle(fontSize: 30)),
          Text(elements.name, style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
