import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gotogether/GetTogether/controllers/RideBookingController.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/customField.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/glassCard.dart';
import 'package:gotogether/common/figures/CIrcle.dart';
import 'package:gotogether/utils/Helper.dart';

class rideForm extends StatelessWidget {
  const rideForm({super.key});
  final color = Colors.tealAccent;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RideBookingController());
    return glassCard(
      color: color,
      title: "Number of Passangers",
      icon: Icons.directions_car_rounded,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          margin: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Helper.isdark(context) ? Colors.black : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: BoxBorder.all(color: Colors.tealAccent, width: 1.0),
          ),
          child: Row(
            children: [
              Icon(Icons.people_alt_rounded, color: Colors.teal, size: 24),
              SizedBox(width: 20),
              GestureDetector(
                onTap: controller.decrement,
                child: Circle(
                  height: 33,
                  width: 33,
                  color: Colors.grey.withOpacity(0.2),
                  child: Icon(Icons.remove, color: Colors.red),
                ),
              ),
              SizedBox(width: 10),
              Obx(
                () => Text(
                  "${controller.passengers.value}",
                  style: TextStyle(
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap: ()=>controller.increment(),
                child: Circle(
                  height: 33,
                  width: 33,
                  color: Colors.grey.withOpacity(0.2),
                  child: Icon(Icons.add, color: Colors.green),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
