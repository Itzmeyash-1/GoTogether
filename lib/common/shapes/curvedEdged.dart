import 'package:flutter/material.dart';

import 'RoundedEdged.dart';

class Curvededged extends StatelessWidget {
  const Curvededged({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: Roundededged(),
      child: child,
    );
  }
}
