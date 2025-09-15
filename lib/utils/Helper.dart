import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Helper{
  Helper._();

  static isdark(BuildContext context){
    return Theme.of(context).brightness==Brightness.dark;
  }

  static deviceHeight(BuildContext context){
    return MediaQuery.of(context).size.height;
  }
  static deviceWidhth(BuildContext context){
    return MediaQuery.of(context).size.width;
  }
}