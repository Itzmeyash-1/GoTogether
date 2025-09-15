
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:gotogether/features/login/loginpage.dart';

import 'ForgetresetController.dart';

class ResetpwdMail extends StatelessWidget {
  const ResetpwdMail({super.key});



  @override
  Widget build(BuildContext context) {
    final controller=ForgotResetController.instance;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: ()=>Get.back(), icon: Icon(Icons.close,color: Colors.red,size: 30,))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset('assets/images/Email motion loading.json'),
              SizedBox(height: 20,),
              Text("Reset Email is Sent to",style: Theme.of(context).textTheme.headlineLarge,),
              SizedBox(height: 15,),
              Text('${controller.email.text}',style: Theme.of(context).textTheme.titleSmall,),
              SizedBox(height: 20,),
              Opacity(opacity: 0.5,
                child: Text("Your account Privacy is our first priority !"
                    " we have sent an safe email to your registered mail,"
                    "check your mail and reset your password"),),
              SizedBox(height: 25,),
              ElevatedButton(
                  onPressed: ()=>Get.to(Loginpage()),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade400,
                      foregroundColor: Colors.black,
                      textStyle: Theme.of(context).textTheme.titleLarge,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),

                      )
                  ),
                  child:Text("DONE")
              ),
              SizedBox(height: 10,),
              Obx(()=> TextButton(
                  onPressed: (){
                    if(controller.remainingsecs==0){
                      controller.resendforgotemail();
                    }
                  },
                  child:(controller.remainingsecs==0? Text("Resent email"):Text("Resend in ${controller.remainingsecs}secs"))),
              )

            ],
          ),

        ),
      ),
    );
  }
}
