import 'package:flutter/material.dart';
import 'package:gotogether/common/button.dart';
import 'package:gotogether/common/dividing_text.dart';
import 'package:gotogether/common/figures/CIrcle.dart';
import 'package:gotogether/common/google_sigin.dart';
import 'package:gotogether/common/shapes/curvedEdged.dart';
import 'package:gotogether/features/login/controller/loginController.dart';
import 'package:gotogether/features/login/widgets/formfields.dart';
import 'package:gotogether/features/login/widgets/header.dart';
import 'package:gotogether/features/login/widgets/login_signin_container.dart';
import 'package:gotogether/features/signup/signin.dart';
import 'package:gotogether/utils/Helper.dart';
import 'package:get/get.dart';

class Loginpage extends StatelessWidget {
  const Loginpage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(


      body: SingleChildScrollView(
        child: Column(
          children: [
            Header(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  LoginSigninContainer(),
                  SizedBox(height: 35,),

                  Formfields(),
                  SizedBox(height: 15,),
                  Button(
                      child: Text("LOG IN"),
                      bgcolor:Theme.of(context).colorScheme.secondary,
                      childcolor: !Helper.isdark(context)?Colors.white:Colors.black,
                      onpressed:(){
                        LoginConroller.instance.login();
                      }
                  ),
                  SizedBox(height: 15,),
                  DividingText(text: "Or sign in with"),
                  SizedBox(height: 15,),

                  GoogleSigin(),



        
        
        
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
