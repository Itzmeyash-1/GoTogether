import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../utils/Helper.dart';
import 'package:get/get.dart';

import '../controllers/LottiefieldController.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class TripPicker extends StatelessWidget {
  const TripPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LottieFieldController());
    final hintStyle = TextStyle(
      color: !Helper.isdark(context)
          ? Colors.black.withOpacity(0.6)
          : Colors.white.withOpacity(0.6),
      fontSize: 16,
    );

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
                    animate: controller.pickupHasFocus.value,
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
                    animate: controller.dropHasFocus.value,
                    repeat: true,
                  ),
                  ),),
              ],
            ),
            Expanded(
              child: Column(
                children: [
                  TypeAheadField(
                    controller: controller.pickupTextController,
                    focusNode: controller.pickFocus,
                    suggestionsCallback: (pattern) async {
                      return await controller.fetchSuggestions(pattern);
                    },
                    itemBuilder: (context, suggestion) {
                      return ListTile(
                        title: Text(suggestion),
                      );
                    },
                    onSelected: (suggestion) { // Note: parameter name is onSelected
                      controller.pickupTextController.text = suggestion;
                      controller.pickuploc.value = suggestion;
                      controller.checkAndNavigate();
                    },
                    builder: (context, controller, focusNode) {
                      return TextField(
                        controller: controller,
                        focusNode: focusNode,
                        decoration: InputDecoration(
                          hintText: "Pickup Location",
                          hintStyle: hintStyle,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                      );
                    },
                    emptyBuilder: (context) {
                      if (controller.pickupTextController.text.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("No data found"),
                      );
                    },
                  ),
                  Obx(()=>Divider(
                    thickness:1,
                    height:15,
                    color: controller.pickupHasFocus.value?Colors.green:Colors.red,
                    endIndent: 8,
                    indent: 8,
                  )),
                  TypeAheadField<String>(
                    controller: controller.dropTextController,
                    focusNode: controller.dropFocus,
                    suggestionsCallback: (pattern) async {
                      return await controller.fetchSuggestions(pattern);
                    },
                    itemBuilder: (context, suggestion) {
                      return ListTile(
                        title: Text(suggestion),
                      );
                    },
                    onSelected: (suggestion) { // Note: parameter name is onSelected
                      controller.dropTextController.text = suggestion;
                      controller.drop.value = suggestion;
                      controller.checkAndNavigate();
                    },
                    builder: (context, controller, focusNode) {
                      return TextField(
                        controller: controller,
                        focusNode: focusNode,
                        decoration: InputDecoration(
                          hintText: "Destination Location",
                          hintStyle: hintStyle,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                      );
                    },
                    emptyBuilder: (context) {
                      if (controller.dropTextController.text.isEmpty) {
                        return const SizedBox.shrink();
                      }
                      return const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("No data found"),
                      );
                    },
                  ),
                ],
              ),
            )



          ],
        ));
  }
}
