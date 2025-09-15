import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/features/PasswordConfiguration/forgetpassword.dart';
import 'package:gotogether/features/login/controller/loginController.dart';
import 'package:gotogether/utils/Validator.dart';

class Formfields extends StatelessWidget {
  const Formfields({super.key});

  @override
  Widget build(BuildContext context) {
    final controller=Get.put(LoginConroller());
    return Form(
      key: controller.formkey,
        child: Column(
          children: [
            TextFormField(
              controller: controller.email,
              keyboardType: TextInputType.emailAddress,
              validator:(value)=> Validator.emailvalidate(value),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18)
                ),
                hintText: "EMail",
                prefixIcon: Icon(Icons.mail_outline_sharp),

              ),
            ),
            SizedBox(height: 15,),
            Obx(()=>TextFormField(
              obscureText: !controller.showpwd.value,
              controller: controller.password,
              validator: (value)=>Validator.validateField("Password",value),

              decoration: InputDecoration(
                  hintText: "Password",
                  contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 18),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18)
                  ),

                  prefixIcon: Icon(Icons.key_rounded),
                  suffixIcon:IconButton(
                      onPressed: (){
                        controller.changeshow();
                      },
                      icon: Icon(!controller.showpwd.value?Icons.visibility_off_outlined:Icons.visibility)),
              ),
            )),

            Row(
              children: [
                Row(
                  children: [
                    Obx(()=> Checkbox(value:controller.checkboxval.value ,
                        onChanged: (val){
                          controller.checkboxval.value=val!;
                        }),
                    ),

                    Text("Remember Me")
                  ],
                ),
                Spacer(),
                TextButton(onPressed: (){
                  Get.to(ForgotPassword());
                }, child: Text("Forget Password?")),
              ],
            )


          ],
        )
    );
  }
}

