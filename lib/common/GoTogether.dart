import 'package:flutter/material.dart';

import '../utils/Helper.dart';

class GoTogether extends StatelessWidget {
  const GoTogether({super.key});

  @override
  Widget build(BuildContext context) {
    return Flexible(child:  Text.rich(
        TextSpan(children: [
          TextSpan(text:"Go",style:  Theme.of(context).textTheme.displayLarge!
              .copyWith(
              color: Theme.of(context).primaryColor,
              fontSize: Helper.deviceWidhth(context)/10,
              fontFamily: "Bungee"
          ),),
          TextSpan(
            text: "Together",style:  Theme.of(context).textTheme.displayLarge!
              .copyWith(
              color: Theme.of(context).colorScheme.secondary,
              fontSize: Helper.deviceWidhth(context)/10,
              fontWeight: FontWeight.w600,
              fontFamily: "Bungee"

          ),),
        ])
    ));
  }
}
