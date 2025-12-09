
import 'package:flutter/material.dart';
import 'package:gotogether/common/shapes/ticketClipper.dart';
import 'package:gotogether/utils/Helper.dart';
class TicketContainer extends StatelessWidget {
  final Widget child;
  final Color color;
  final double notchRadius;
  final double borderRadius;
   Color borderColour;

  TicketContainer({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.notchRadius = 30,
    this.borderRadius = 20,
    this.borderColour=Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TicketClipper(
        notchRadius: notchRadius,
        borderRadius: borderRadius,
      ),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(

          gradient: LinearGradient(
              colors: [
                color,
                Helper.isdark(context)?Colors.teal.withOpacity(0.5):Colors.teal.withOpacity(0.1)

              ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

          ),
          border: BoxBorder.fromBorderSide(
            BorderSide(
              color: borderColour,
              width: 1.5,
            ),
          ),

        ),
        child: child,
      ),
    );
  }
}
