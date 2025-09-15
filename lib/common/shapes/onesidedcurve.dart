import 'package:flutter/material.dart';

import 'onesidedclipper.dart';
class Onesidedcurve extends StatelessWidget {
  const Onesidedcurve({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: onesidedclipper(),
      child: child,
    );
  }
}
