import 'package:flutter/cupertino.dart';

class onesidedclipper extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {

    final path=Path();
    path.lineTo(0, size.height);


    final first=Offset(0, size.height-60);
    final second =Offset(90, size.height-60);
    path.quadraticBezierTo(first.dx, first.dy,second.dx, second.dy);
    path.lineTo(size.width, size.height-60);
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