

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gotogether/utils/Helper.dart';

class Tappbar extends StatelessWidget implements PreferredSizeWidget{
  const Tappbar({super.key, this.showarrow=true,this.child, this.actions});

  final bool showarrow;
  final Widget? child;
  final List<Widget>? actions;


  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showarrow,
      backgroundColor: Colors.transparent,
      foregroundColor:Helper.isdark(context)?Colors.black: Colors.white,
      title: child,
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(double.infinity,56);
}
