import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:gotogether/features/login/loginpage.dart';

import '../../data/repositories/authentication.dart';
import 'EmailVerifyController.dart';
class EmailVerify extends StatelessWidget {
  const EmailVerify({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());
    final currentusermail = FirebaseAuth.instance.currentUser?.email;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed:
                () {Get.offAll(AuthenticationRepository.instance.signout());
              Get.offAll(Loginpage());},
            icon: Icon(Icons.close, color: Colors.red, size: 30),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Lottie.asset('assets/images/Email motion loading.json'),
              SizedBox(height: 20),
              Text(
                "Verify Your Email Address",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 20),
              Opacity(
                opacity: 0.5,
                child: Text(
                  "Congratulation your account has been created ,"
                      " Verify your email address to access the features of GoTogether",
                ),
              ),
              SizedBox(height: 30),
              Opacity(
                opacity: 0.6,
                child: Text(
                  'Email:$currentusermail',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  controller.checkemailverification();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade400,
                  foregroundColor: Colors.black,
                  textStyle: Theme.of(context).textTheme.titleLarge,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text("CONTINUE"),
              ),
              SizedBox(height: 10),
              Obx(()=> TextButton(
                onPressed: controller.remainingsecs.value == 0
                    ? () {
                  controller.sendemailverification();
                } : null,
                child: Text(
                  controller.remainingsecs == 0
                      ? "Resent email"
                      :
                  'resend in ${controller.remainingsecs.value} s',
                ),
              ),),

            ],
          ),
        ),
      ),
    );
  }
}
