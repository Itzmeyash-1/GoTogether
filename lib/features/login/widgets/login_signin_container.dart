import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/Helper.dart';
import '../../signup/signin.dart';


class LoginSigninContainer extends StatelessWidget {
  const LoginSigninContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.2),
        borderRadius: BorderRadius.circular(28),


      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                  minimumSize: Size(10,50),
                  backgroundColor:Colors.green,
                  foregroundColor:Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(topRight: Radius.zero,bottomRight: Radius.zero,topLeft: Radius.circular(28),bottomLeft: Radius.circular(28)
                      )
                  )


              ),

              child: Text("Log In"),
            ),
          ),
          Expanded(
            child: ElevatedButton(

              onPressed: () {
                Get.to(Signin());
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.withOpacity(0.1),
                  foregroundColor: Colors.white,
                  minimumSize: Size(10,50),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(bottomLeft: Radius.zero,topLeft: Radius.zero,topRight: Radius.circular(28),bottomRight: Radius.circular(28)
                      )
                  )

              ),
              child: Text("Register"),
            ),
          ),

        ],
      ),
    );
  }
}
