import 'package:flutter/material.dart';

class AppName extends StatelessWidget {
  final String title;
  const AppName({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
          color: Colors.orange, fontSize: 27, fontWeight: FontWeight.bold),
    );
  }
}
