import 'package:flutter/material.dart';

class Bookride extends StatelessWidget {
  const Bookride({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text.rich(TextSpan(
        children: [
          TextSpan(
            text: "Book",
            style: TextStyle(
                color: Colors.blue,
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: 'Bungee'
            ),
          ),
          TextSpan(
            text: " Your",
            style: TextStyle(
                color: Colors.teal,
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: 'Bungee'
            ),
          ),
          TextSpan(
            text: " Ride",
            style: TextStyle(
                color: Colors.green,
                fontSize: 25,
                fontWeight: FontWeight.bold,
                fontFamily: 'Bungee'
            ),
          ),

        ]
    ));
  }
}
