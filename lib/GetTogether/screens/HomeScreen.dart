import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/widgets/travel_highlets.dart';
import 'package:lottie/lottie.dart';
import 'package:gotogether/GetTogether/screens/Maps/OpenstreetMap.dart';
import 'package:gotogether/GetTogether/widgets/trip_picker.dart';
import 'package:gotogether/common/GoTogether.dart';
import 'package:gotogether/features/login/loginpage.dart';
import 'package:gotogether/utils/Helper.dart';

import '../controllers/LottiefieldController.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Opacity(
            opacity: 0.12,
            child: Image.asset(
              Helper.isdark(context)
                  ? "assets/images/WhatsApp Image 2025-09-14 at 23.43.06_c9f9c829.jpg"
                  : "assets/images/WhatsApp Image 2025-09-14 at 23.43.05_9b59d4b8.jpg",
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 56,
                bottom: 10,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 10),
                  GoTogether(),
                  Opacity(
                    opacity: 0.8,
                    child: Text(
                      "Ride & Parcel",
                      style: TextStyle(
                        color: Helper.isdark(context)
                            ? Colors.tealAccent
                            : Colors.teal,
                        fontFamily: "Bungee",
                      ),
                    ),
                  ),
                  SizedBox(height: 25),
                  TripPicker(),
                  SizedBox(height: 20),
                  TextButton(
                    onPressed: () {
                      Get.to(Openstreetmap());
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(35),
                        side: BorderSide(
                          width: 1,
                          color: Helper.isdark(context)
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.my_location_outlined),
                        Text(
                          " Select on Map",
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall!.copyWith(color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                  Divider(thickness: 1, height: 20),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    //height: 150,
                    child: Opacity(
                      opacity: 0.7,
                      child: Text(
                        "Start exploring new places and deliver with GoTogether 🚗📦",
                        style: TextStyle(
                          fontSize: 15,
                          color: Helper.isdark(context) ? Colors.white70 : Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  Opacity(
                    opacity: 0.7,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset("assets/images/Concept.png"),
                    ),
                  ),
                  SizedBox(height: 10,),
                  TravelHighlights(),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
