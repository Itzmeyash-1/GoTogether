import 'package:flutter/material.dart';

class DividingText extends StatelessWidget {
  const DividingText({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Flexible(
          child: Divider(
            indent: 0,
            endIndent: 5,
            thickness: 0.3,

          ),
        ),
        Opacity(opacity: 0.6,
            child: Text(text)),
        Flexible(
          child: Divider(
            indent: 5,
            endIndent: 0,
            thickness: 0.3,

          ),
        ),
      ],
    );
  }
}
