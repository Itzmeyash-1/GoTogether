import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:gotogether/GetTogether/screens/Booking/Ticket.dart';
import 'package:gotogether/GetTogether/widgets/RideBooking/HeaderDateWidget.dart';
import 'package:gotogether/common/bookRide.dart';
import 'package:gotogether/common/shapes/RideTicketCard.dart';
import 'package:gotogether/utils/Helper.dart';

class Bookings extends StatelessWidget {
  const Bookings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        //centerTitle: true,
        title: Bookride(),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios, color: Colors.blueAccent),
        ),

      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 22),
        child: Column(
          children: [
            HeaderDateWidget(),
            SizedBox(height: 10),
            ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context,index){
                  return GestureDetector(
                    onTap: (){
                      Get.snackbar("success", "thank you",snackPosition: SnackPosition.BOTTOM);
                    },
                    child: Ticket(
                      Source: "Kadapa",
                      Destination: "Tirupati",
                      seats: 3,
                      starttime: "10:00 AM",
                      endtime: "2:00 PM",
                      price: 550,
                      driverName: "John Doe",
                      driverImage: "https://example.com/john.jpg",
                      rating: 4.5,
                    ),
                  );
                })
          ],
        ),
      ),
    );
  }
}
