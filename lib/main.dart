// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:sakina_app/screens/home.dart';

void main() {
  runApp(sakina());
}

// ignore: camel_case_types
class sakina extends StatelessWidget {
  const sakina({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}
