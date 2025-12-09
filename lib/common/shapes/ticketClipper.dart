import 'package:flutter/material.dart';

class TicketClipper extends CustomClipper<Path> {
  final double notchRadius;
  final double borderRadius;

  TicketClipper({
    required this.notchRadius,
    required this.borderRadius,
  });

  @override
  Path getClip(Size size) {
    final path = Path();
    final width = size.width;
    final height = size.height;

    // Start at top-left corner
    path.moveTo(borderRadius, 0);

    // 🔹 Top edge + top-right corner
    path.lineTo(width - borderRadius, 0);
    path.quadraticBezierTo(width, 0, width, borderRadius);

    // 🔹 Right edge (add notch in the middle)
    path.lineTo(width, height / 2 - notchRadius);
    path.arcToPoint(
      Offset(width, height / 2 + notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );
    path.lineTo(width, height - borderRadius);

    // 🔹 Bottom-right corner
    path.quadraticBezierTo(width, height, width - borderRadius, height);

    // 🔹 Bottom edge
    path.lineTo(borderRadius, height);

    // 🔹 Bottom-left corner
    path.quadraticBezierTo(0, height, 0, height - borderRadius);

    // 🔹 Left edge (add notch in the middle)
    path.lineTo(0, height / 2 + notchRadius);
    path.arcToPoint(
      Offset(0, height / 2 - notchRadius),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );
    path.lineTo(0, borderRadius);

    // 🔹 Top-left corner
    path.quadraticBezierTo(0, 0, borderRadius, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(TicketClipper oldClipper) =>
      oldClipper.notchRadius != notchRadius ||
          oldClipper.borderRadius != borderRadius;
}
