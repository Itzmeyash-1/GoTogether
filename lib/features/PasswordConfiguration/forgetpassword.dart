import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/Validator.dart';
import 'ForgetresetController.dart';


class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});


  @override
  Widget build(BuildContext context) {

    final controller=Get.put(ForgotResetController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.close, color: Colors.indigoAccent),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Forgot Password",
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                  fontWeight: FontWeight.normal,
                  color: Colors.indigoAccent,
                ),
              ),
              SizedBox(height: 20),
              Opacity(
                opacity: 0.7,
                child: Text(
                  "No Worries! enter your registered mail here and reset your password!",
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              SizedBox(height: 25),
              Form(
                key:controller.formkey ,
                child: TextFormField(
                  autofocus: true,
                  controller: controller.email,
                  validator: (value) => Validator.emailvalidate(value),
                  keyboardType: TextInputType.emailAddress,
                  style: Theme.of(context).textTheme.titleMedium,

                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(20),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    hintText: "Enter registered email",
                    prefixIcon: Icon(Icons.mark_email_read_outlined,color: Colors.deepPurple,),
                  ),
                ),
              ),
              SizedBox(height: 50),
              ElevatedButton(
                onPressed: () {
                  controller.sendforgotemail();
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    minimumSize: Size(double.infinity,50),
                    foregroundColor: Colors.black,
                    textStyle: Theme.of(context).textTheme.titleLarge,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    )

                ),
                child: Text("Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
