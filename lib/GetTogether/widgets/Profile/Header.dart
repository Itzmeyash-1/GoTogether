import 'package:flutter/material.dart';

import '../../../common/shapes/curvedEdged.dart';
import '../../../utils/Helper.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Curvededged(
      child: Container(
        padding: EdgeInsets.only(top: 56),
        decoration: BoxDecoration(
            image: DecorationImage(
                opacity: 0.5,
                fit: BoxFit.fill,
                image: AssetImage(Helper.isdark(context)?"assets/images/WhatsApp Image 2025-09-14 at 23.43.06_c9f9c829.jpg":
                "assets/images/WhatsApp Image 2025-09-14 at 23.43.05_9b59d4b8.jpg",))
        ),
        width: double.infinity,
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/logo.png"),
            ),
            const SizedBox(height: 12),
            Text(
              "profile name",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "@example.com",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
