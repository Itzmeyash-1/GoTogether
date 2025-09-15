import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/features/signup/signincontroller.dart';
import 'package:gotogether/utils/Validator.dart';

import '../../../common/button.dart';

class SigninFields extends StatelessWidget {
  const SigninFields({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =Get.put(SigninController());
    return  Form(
      key: controller.formkey,

      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.fname,
                  validator: (val)=>Validator.validateField("First Name", val),

                  decoration: InputDecoration(
                    labelText: "First Name",


                  ),
                ),
              ),
              SizedBox(width: 10,),

              Expanded(
                child: TextFormField(
                  controller: controller.lname,
                  validator: (value)=>Validator.validateField("LastName", value),
                  decoration: InputDecoration(
                    labelText: "Last Name",


                  ),
                ),
              )
            ],
          ),
          SizedBox(height: 15,),
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            controller: controller.email,
            validator: (value)=>Validator.emailvalidate(value),
            decoration: InputDecoration(
              labelText: "Email",
              prefixIcon: Icon(Icons.email_outlined),


            ),
          ),
          SizedBox(height: 15),
          TextFormField(
            controller: controller.phone,
            validator: (value)=>Validator.phonenumbervalidate(value),
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: "phone",
              prefixIcon: Icon(Icons.phone),


            ),
          ),
          SizedBox(height: 15,),
          DropdownButtonFormField(
              dropdownColor: Colors.grey,
              validator: (value)=>Validator.validateField("Gender", value),
              decoration: InputDecoration(

                  labelText: "Gender"
              ),
              items: ["Male","Female"].map((e){return DropdownMenuItem(value:e,child: Text(e));}).toList(),
              onChanged: (value){
                controller.gender.text=value!;
              }
          ),
          SizedBox(height: 15,),
          Obx(()=>TextFormField(
            obscureText: !controller.pwdshow.value,
            controller: controller.password,
            validator: (value)=>Validator.pwdvalidate(value),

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
                  icon: Icon(controller.pwdshow.value?Icons.visibility:Icons.visibility_off_outlined)),
            ),
          )),
          SizedBox(height: 15,),
          Obx(()=>TextFormField(
            readOnly: true,
            keyboardType: TextInputType.datetime,
            controller: TextEditingController(
                text: controller.dob.value==null? '':"${controller.dob.value?.day}/${controller.dob.value?.month}/${controller.dob.value?.year}"
            ),
            onTap: ()=>controller.pickdate(context),

            decoration: InputDecoration(
              hintText: "Date of Birth",
              prefixIcon: Icon(Icons.calendar_month_outlined),



            ),
          ),),


          SizedBox(height: 25,),
          Button(
              child: Text("SIGN UP"),
              bgcolor: Theme.of(context).colorScheme.primary,
              childcolor: Colors.black,
              onpressed: (){
                controller.signup();

              })


        ],
      ),
    );
  }
}
