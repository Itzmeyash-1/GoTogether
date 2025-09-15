import 'package:flutter/material.dart';

class Validator{
  Validator._();
  static emailvalidate(String? value){
    final email=RegExp(r'^[\w\.-]+@[\w-]+\.[\w-]{2,6}');
    if(value==null || value.isEmpty){
      return "Email Field is required";
    }
    if(!email.hasMatch(value)){
      return 'Enter a Valid Email';
    }
    return null;
  }

  static pwdvalidate(String? value){
    if(value==null || value.isEmpty){
      return "Password Field is required";
    }
    if(!value.contains(RegExp(r'[A-Z]'))){
      return "Password should contains atleast one Uppercase Letter";
    }
    if(!value.contains(RegExp(r'[a-z]'))){
      return "Password should contains atleast one Lowercase Letter";
    }
    if(!value.contains(RegExp(r'[0-9]'))){
      return "Password should contains atleast one digit";
    }
    if(!value.contains(RegExp(r'\W'))){
      return "Password should contains atleast one Special Character";
    }
  }

  static validateField(String Field,String? value){
    if(value==null || value.isEmpty){
      return "$Field Field is required";
    }
  }
  static phonenumbervalidate(String? num){
    if(num==null || num.isEmpty){
      return 'Phone Number is required';
    }
    final number=RegExp(r'^\d{10}$');

    if(!number.hasMatch(num)){
      return 'Enter a Valid Phone number';
    }


  }
}