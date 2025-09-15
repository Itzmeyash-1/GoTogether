import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../utils/Helper.dart';
import 'package:get/get.dart';

import '../controllers/LottiefieldController.dart';

class TripPicker extends StatelessWidget {
  const TripPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LottieFieldController());
    return Container(

        decoration: BoxDecoration(

          color: Helper.isdark(context)?Colors.grey.withOpacity(0.25):Colors.grey.withOpacity(0.5),
          borderRadius: BorderRadius.circular(10),

        ),
        child:Row(
          children: [
            Column(

              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0,right: 8.0,top: 8.0,bottom: 0),
                  child:Obx(()=> Lottie.asset(
                    "assets/images/Location Lottie Animation (1).json",
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                    animate: controller.dropHasFocus.value,
                    repeat: true,
                  ),
                  ),),
                Text("|",style: TextStyle(color:Colors.green),),
                Text("|",style: TextStyle(color:Colors.blue)),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0,right: 8.0,top: 0.0,bottom: 8.0),
                  child: Obx(()=>Lottie.asset(
                    "assets/images/Location Lottie Animation.json",
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                    animate: controller.pickupHasFocus.value,
                    repeat: true,
                  ),
                  ),),
              ],
            ),
            Expanded(
              child: Column(
                children: [
                  TextFormField(
                    focusNode: controller.dropFocus,
                    decoration: InputDecoration(
                        hintText: "Pickup Location",
                        hintStyle:TextStyle(
                          color: !Helper.isdark(context)?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6), // 40% visible
                          fontSize: 16, // optional
                        ),
                        border: InputBorder.none

                    ),
                  ),
                  Obx(()=>Divider(
                    thickness:1,
                    height:15,
                    color: controller.dropHasFocus.value?Colors.green:Colors.red,
                    endIndent: 8,
                    indent: 8,
                  )),
                  TextFormField(
                    focusNode: controller.pickFocus,
                    decoration: InputDecoration(
                        hintText: "Destination Location",
                        border: InputBorder.none,
                        hintStyle:TextStyle(
                        color: !Helper.isdark(context)?Colors.black.withOpacity(0.6):Colors.white.withOpacity(0.6), // 40% visible
                        fontSize: 16, // optional
                      ),
                    ),),
                ],
              ),
            )



          ],
        ));
  }
}
