import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:gotogether/GetTogether/screens/earnings/Earningscard.dart';

class Earnings extends StatelessWidget {
  const Earnings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: "Earnings ",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              TextSpan(
                text: "&",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
              TextSpan(
                text: "Transactions",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Earningscard(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text("Transaction History ",style: Theme.of(context).textTheme.titleMedium,),
                      Icon(Icons.history),
                    ],
                  ),
                  Divider(height: 10,thickness: 2,color: Colors.grey.withOpacity(0.5),),
                  SizedBox(height: 60,),
                  Opacity(
                    opacity: 0.6,
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("NO Transactions Yet! ",style: Theme.of(context).textTheme.titleLarge,),
                          Icon(Icons.history_rounded),
                        ],
                      ),
                    ),
                  ),


                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
