import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/bindings/bindings.dart';

import 'package:gotogether/utils/theme/customtheme.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "yourPA",
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: CustomTheme.lightTheme,
      darkTheme: CustomTheme.darkTheme,
      initialBinding: bindings(),
      home: Column(

        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: CircularProgressIndicator())
        ],
      )

    );
  }
}
