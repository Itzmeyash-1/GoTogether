

import 'package:flutter/material.dart';
import 'package:gotogether/utils/theme/textTheme.dart';

class CustomTheme{

  CustomTheme._();


  static final lightTheme=ThemeData(
      primaryColor: Color(0xFF1976D2) ,
      secondaryHeaderColor: Colors.green,
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary:Color(0xFF1976D2),
        onPrimary: Colors.white,
        secondary: Colors.green,
        onSecondary: Colors.black,
      ),
      textTheme: textTheme.lighttexttheme,
      brightness: Brightness.light,

      inputDecorationTheme: InputDecorationTheme(

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),

          borderSide: BorderSide(
            width: 1
          )
        ),
          contentPadding: EdgeInsets.symmetric(horizontal: 15,vertical: 15)
      )
      );

  static final darkTheme=ThemeData(
    primaryColor: Color(0xFF1976D2),
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        primary: Color(0xFF1976D2),
        onPrimary: Colors.white,
        secondary: Colors.green,
        onSecondary: Colors.black,
      ),
      textTheme: textTheme.darktexttheme,
      inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  width: 1
              )
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 15,vertical: 15)
      )
  );

}