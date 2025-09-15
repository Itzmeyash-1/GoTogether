import 'package:flutter/material.dart';
import 'package:gotogether/common/GoTogether.dart';

import '../../../common/TAppBar.dart';
import '../../../common/shapes/onesidedcurve.dart';
import '../../../utils/Helper.dart';

class curvedHeader extends StatelessWidget {
  const curvedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return  Onesidedcurve(
      child: Container(
        //height: 200,
        color: Helper.isdark(context)?Colors.white:Colors.black,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Tappbar(
              child: Opacity(opacity: 0.6,
              child: Text("Create your Account  ",)),
            ),
            SizedBox(height: 10,),
            GoTogether(),
            SizedBox(height: 60,),

          ],
        ),
      ),
    );
  }
}
