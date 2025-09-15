import 'package:flutter/material.dart';


class Circle extends StatelessWidget {
  const Circle({super.key, required this.height, required this.width, this.color, this.child});
  
  final double height;
  final double width;
  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color ?? null,
        borderRadius: BorderRadius.circular(100)
      ),
      child: child,
      
    );
  }
}
