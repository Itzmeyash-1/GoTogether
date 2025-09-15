import 'package:flutter/material.dart';

class textTheme {
  textTheme._();

  // Light Mode TextTheme
  static TextTheme lighttexttheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 48,
      fontWeight: FontWeight.bold,
    ), // H1
    displayMedium: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.bold,
    ), // H2
    displaySmall: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ), // H3
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
    ), // H4
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ), // H5
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ), // H6
    titleMedium: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w500,
    ), // Subtitle1
    titleSmall: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ), // Subtitle2
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
    ), // Body1
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
    ), // Body2
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ), // Button
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
    ), // Caption
    labelSmall: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w400,
    ), // Overline
  );

  // Dark Mode TextTheme
  static TextTheme darktexttheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 48,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.bold,
    ),
    displaySmall: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w500,
    ),
    titleSmall: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.normal,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
    ),
    labelSmall: TextStyle(
      fontSize: 10,
      fontWeight: FontWeight.w400,
    ),
  );
}
