import 'package:flutter/material.dart';

import '../../../common/figures/CIrcle.dart';
import '../../../common/shapes/curvedEdged.dart';
import '../../../utils/Helper.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Curvededged(
      child: Container(
        //height: 250,
        width: double.infinity,
        color: Helper.isdark(context)?Colors.white:Colors.black,
        child: Stack(
          children: [
            Positioned(
              bottom: -100,
              left: -80,
              child: Circle(
                height: 200,
                width: 200,
                color: Colors.green.withOpacity(0.2),
              ),
            ),
            Positioned(
              top: -50,
              right: -80,
              child: Circle(
                height: 200,
                width: 200,
                color: Colors.blue.withOpacity(0.2),
              ),
            ),
            Positioned(
                bottom: 0,
                left: Helper.deviceWidhth(context)/2-90,
                child: Opacity(opacity: 0.4,
                child: Image.asset("assets/images/logo.png",height: 100,width: 200,)),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                top: 56,
                right: 16,
                bottom: 30,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  Center(
                    child:Text.rich(
                      TextSpan(children: [
                        TextSpan(text:"Go",style:  Theme.of(context).textTheme.displayLarge!
                            .copyWith(
                            color: Theme.of(context).primaryColor,
                            fontSize: Helper.deviceWidhth(context)/8,
                            fontFamily: "Bungee"
                        ),),
                        TextSpan(
                          text: "Together",style:  Theme.of(context).textTheme.displayLarge!
                            .copyWith(
                            color: Theme.of(context).colorScheme.secondary,
                            fontSize: Helper.deviceWidhth(context)/8,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Bungee"

                        ),),
                        ])
                  )

                 ),
                  SizedBox(height: 10,),
                  Text(
                      "Ride & Parcel",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color:Colors.teal,
                      )
                  ),
                  SizedBox(height: 20,)


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
