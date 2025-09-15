import 'package:flutter/material.dart';
import 'package:gotogether/common/TAppBar.dart';
import 'package:gotogether/common/button.dart';
import 'package:gotogether/common/dividing_text.dart';
import 'package:gotogether/common/shapes/onesidedcurve.dart';
import 'package:gotogether/data/repositories/authentication.dart';
import 'package:gotogether/features/login/loginpage.dart';
import 'package:get/get.dart';
import 'package:gotogether/features/signup/signincontroller.dart';
import 'package:gotogether/features/signup/widgets/formfields.dart';
import 'package:gotogether/features/signup/widgets/header.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:get/get.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            curvedHeader(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  SigninFields(),
                  SizedBox(height: 20,),
                  DividingText(text: "Or Sign up with"),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          AuthenticationRepository.instance.signinwithgoogle();
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          backgroundImage: AssetImage(
                            "assets/images/google.png",
                          ),
                          radius: 20,
                        ),
                      ),
                      SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          Get.snackbar(
                            "image clicked",
                            "will enabled later",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                        child: CircleAvatar(
                          backgroundColor: Colors.black,
                          backgroundImage: AssetImage(
                            "assets/images/images.png",
                          ),
                          radius: 20,
                        ),
                      ),
                    ],
                  ),
                  //SizedBox(height: 8,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Have a Account?"),
                      TextButton(
                        onPressed: () => Get.offAll(Loginpage()),
                        child: Text(
                          "SIGN IN",
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(
                                color: Colors.tealAccent.shade400,

                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
