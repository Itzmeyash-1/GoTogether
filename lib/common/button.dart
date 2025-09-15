import 'package:flutter/material.dart';

import '../utils/Helper.dart';

class Button extends StatelessWidget {
  const Button({super.key, required this.child, required this.bgcolor,  this.childcolor, required this.onpressed});

  final Widget child;
  final Color bgcolor;
  final Color? childcolor;
  final VoidCallback onpressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity,50),
            backgroundColor: bgcolor,
            foregroundColor: childcolor ?? null,
            elevation: 4,
            shadowColor: Helper.isdark(context)?Colors.grey:Colors.white,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            )
        ),
        onPressed: onpressed,
        child:child);
  }
}
