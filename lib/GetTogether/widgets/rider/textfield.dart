import 'package:flutter/material.dart';
import 'package:gotogether/utils/Helper.dart';

class buildTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData icon;

  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;

  const buildTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.controller,
    required this.icon,

    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark=Helper.isdark(context);
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      validator: (value) =>
          value == null || value.isEmpty ? "Please enter $label" : null,
      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        icon: Icon(icon, color: Colors.blueAccent),
        labelText: label,
        hintText: hint,
        hintStyle: TextStyle(
          color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
        ),
        labelStyle: TextStyle(
          color: isDark ? Colors.blue.shade200 : Colors.blueAccent,
          fontWeight: FontWeight.w500,
        ),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      ),
    );
  }
}
