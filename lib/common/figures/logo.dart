import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key, required this.radius});
  final double radius;


  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundImage: AssetImage("assets/images/logo.png"),
      radius: radius,
    );
  }
}
