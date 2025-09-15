import 'package:flutter/material.dart';
import 'package:gotogether/data/repositories/authentication.dart';
import 'package:get/get.dart';
import 'package:gotogether/features/login/controller/loginController.dart';

import '../utils/Helper.dart';

class GoogleSigin extends StatelessWidget {
  const GoogleSigin({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity,50),
            backgroundColor: Helper.isdark(context)?Colors.black:Colors.white,
            foregroundColor: !Helper.isdark(context)?Colors.black:Colors.white,

            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                    width: 1.0,
                    color: !Helper.isdark(context)?Colors.black:Colors.white
                )
            ),
            padding: EdgeInsets.only(left: Helper.deviceWidhth(context)/2-60),

          ),
          onPressed: (){
            LoginConroller.instance.googlelogin();
          },
          child: Row(
            children: [
              ClipRRect(
                  borderRadius:BorderRadius.circular(100),
                  child: Image.asset('assets/images/google.png',height: 30,)),
              SizedBox(width: 10,),
              Text("Google"),
            ],
          ),

        ),
        SizedBox(height: 10,),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity,50),
            backgroundColor: Helper.isdark(context)?Colors.black:Colors.white,
            foregroundColor: !Helper.isdark(context)?Colors.black:Colors.white,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(
                width: 1.0,
                color: !Helper.isdark(context)?Colors.black:Colors.white
              )
            ),
            padding: EdgeInsets.only(left: Helper.deviceWidhth(context)/2-70),

          ),
          onPressed: (){

          },
          child:Row(
            children: [
              ClipOval(
                  child: Image.asset(
                    'assets/images/images.png',
                    width: 30,
                    height: 30,
                    fit: BoxFit.cover,
                  ),
                ),

              const SizedBox(width: 10),
              const Text(
                "APPLE",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          )

        ),
      ],
    );
  }
}
