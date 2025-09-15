import 'package:flutter/material.dart';

class Roundededged extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {

    final path=Path();
    path.lineTo(0, size.height);
    final firstcurve=Offset(0, size.height-30);
    final secondcurve=Offset(40, size.height-30);
    path.quadraticBezierTo(firstcurve.dx, firstcurve.dy,secondcurve.dx, secondcurve.dy);
    path.lineTo(size.width-40, size.height-30);
    final startcurve=Offset(size.width, size.height-30);
    final endcurve=Offset(size.width, size.height);
    path.quadraticBezierTo(startcurve.dx,startcurve.dy, endcurve.dx, endcurve.dy);
    path.lineTo(size.width, 0);

    path.close();
    return path;
    // TODO: implement getClip
    throw UnimplementedError();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
    // TODO: implement shouldReclip
    throw UnimplementedError();
  }
  
}