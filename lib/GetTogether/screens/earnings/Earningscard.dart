import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class Earningscard extends StatelessWidget {
  const Earningscard({super.key});

  @override
  Widget build(BuildContext context) {
    return  Card(
      elevation: 10,
      shadowColor: Colors.grey.withOpacity(0.2),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  Colors.orange.shade400,
                  Colors.pink.shade300,
                  Colors.purple.shade300,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),



          // Centered earnings text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Total Earnings",
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(
                  color: Colors.blue.shade100,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "₹ 0.00",
                style: Theme.of(context).textTheme.headlineLarge!
                    .copyWith(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 50,
                  shadows: [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(2, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              Opacity(
                opacity: 0.8,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.tips_and_updates,color: Colors.red,size: 14,),
                    Text("Publish more rides - Earn more Money ",),

                  ],
                ),
              )
            ],
          ),
         Lottie.asset("assets/images/Celebration.json"),

        ],
      ),
    );
  }
}
