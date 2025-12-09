import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';

class customField extends StatelessWidget {
  final TextEditingController controller;
  final IconData icon;
  final String label;
  final String hint;
  final Color color;
  final TextInputType inputType;
  int maxLines ;
  customField({
    super.key,
    required this.controller,
    required this.icon,
    required this.label,
    required this.hint,
    required this.color,
    this.maxLines=1,
    this.inputType=TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {

    return  TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: inputType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: color),
        labelText: label,
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade500),
        filled: true,
        labelStyle:TextStyle(color: color) ,
       // fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: 1.3),
        ),
      ),
    );
  }
}
