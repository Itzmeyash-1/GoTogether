import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/widgets/Profile/Header.dart';
import 'package:gotogether/common/shapes/curvedEdged.dart';
import 'package:gotogether/data/repositories/authentication.dart';
import 'package:gotogether/features/login/loginpage.dart';
import 'package:gotogether/utils/Helper.dart';

import '../../widgets/Profile/MenuItem.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Helper.isdark(context);

    return Scaffold(

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 25,),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ProfileHeader(),




            // Account Settings
            Card(
              //color: Colors.grey.withOpacity(0.1),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Column(
                children: [
                  buildProfileOption(

                    icon: Icons.person_outline,
                    title: "Edit Profile",
                    onTap: () {},
                  ),
                  buildProfileOption(

                    icon: Icons.mobile_friendly,
                    title: "My Bookings",
                    onTap: () {},
                  ),
                  buildProfileOption(

                    icon: Icons.bus_alert,
                    title: "My Trips",
                    onTap: () {},
                  ),
                  buildProfileOption(

                    icon: Icons.car_crash,
                    title: "My Vehicles",
                    onTap: () {},
                  ),
                  buildProfileOption(

                    icon: Icons.security_outlined,
                    title: "Privacy & Security",
                    onTap: () {},
                  ),
                  buildProfileOption(
                    icon: Icons.notifications_outlined,
                    title: "Notifications",
                    onTap: () {},
                  ),
                  buildProfileOption(
                    icon: Icons.payment_outlined,
                    title: "Payment Methods",
                    onTap: () {},
                  ),
                  buildProfileOption(
                    icon: Icons.help_outline,
                    title: "Help & Support",
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Logout Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.withOpacity(0.1),
                foregroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),

                ),
              ),
              icon: const Icon(Icons.logout),
              label: const Text("Log Out"),
              onPressed: () {
                Get.defaultDialog(
                  titlePadding:EdgeInsets.all(16) ,
                  contentPadding: EdgeInsets.only(top: 8,right: 10,left: 10,bottom: 20), 
                  buttonColor: Colors.green,
                  radius: 15,


                  title: "Log Out",
                  titleStyle: TextStyle(color: Colors.blue,fontSize: 30),
                  middleText: "Are you Sure?",
                  middleTextStyle:TextStyle(color: Colors.red) ,
                  textConfirm: "Yes",
                  textCancel: "No",
                  onCancel: ()=>Get.back(),
                  onConfirm: () {
                    AuthenticationRepository.instance.signout();
                    Get.offAll(Loginpage());


                  }

                );


              },
            ),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }

  
  }

