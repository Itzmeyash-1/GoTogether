
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../utils/Helper.dart';

class Animationloaders extends StatelessWidget {
  const Animationloaders({super.key, required this.text, required this.animation,  this.showaction=false, this.actiontext, this.onaction});

  final String text;
  final String animation;
  final bool showaction;
  final String? actiontext;
  final VoidCallback? onaction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            animation,
            width: Helper.deviceWidhth(context) * 0.8,
            fit: BoxFit.contain,
            animate: true,

            // height: Helper.DeviceHeight(context)*0.6,
          ),
          SizedBox(height: 20),
          Text(
            text,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: Colors.teal),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          if (showaction)
            ElevatedButton(onPressed: onaction, child: Text('$actiontext')),
        ],
      ),
    );
  }
}
