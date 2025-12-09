import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gotogether/common/shapes/RideTicketCard.dart';
import 'package:gotogether/utils/Helper.dart';

class Ticket extends StatelessWidget {
  final String Source;
  final String Destination;
  final int seats;
  final String starttime;
  final String endtime;
  final int price;
  final String driverName;
  String driverImage;
  final double rating;


    Ticket({super.key, required this.Source, required this.Destination, required this.seats, required this.starttime, required this.price, required this.endtime, required this.driverName, this.driverImage="", required this.rating});

  @override
  Widget build(BuildContext context) {
    return  TicketContainer(
      color:Helper.isdark(context)?Colors.grey.withOpacity(0.15): Colors.grey.shade200,
      borderRadius: 20,
      borderColour: Colors.tealAccent,
      notchRadius: 20,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 16,
          right: 8,
          top: 16,
          bottom: 8
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: MediaQuery.sizeOf(context).width/2-70,
                  child:Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                          Source,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,

                          )),
                      _verticalLine(color: Colors.teal.withOpacity(0.5)),
                      Icon(CupertinoIcons.car_detailed, color: Colors.blue),
                      _verticalLine(color: Colors.redAccent.withOpacity(0.5)),
                      Text(
                          Destination,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,

                          ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 5,),


                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 1.2,
                  height: 100,
                  color: Colors.grey.withOpacity(0.4),
                ),

                Expanded(
                  child: Column(

                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FieldInfo(icon: Icons.chair_sharp, text:"$seats - left"),
                      SizedBox(height: 6,),
                      FieldInfo(icon: Icons.access_time, text: "$starttime --$endtime"),
                      SizedBox(height: 10,),
                      ElevatedButton.icon(onPressed: (){},
                          label: Text("550",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,fontFamily: "Bungee"),),
                        icon: Icon(Icons.currency_rupee,color: Colors.green,size: 24,),

                          style: ElevatedButton.styleFrom(
                            backgroundColor:Helper.isdark(context) ?Colors.black.withOpacity(0.2):Colors.white.withOpacity(0.22),
                            minimumSize: Size(double.infinity, 40),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),

                          ),
                      )
                    ],
                  ),
                )
              ],
            ),
            SizedBox(height: 4,),
            Divider(color: Colors.grey.withOpacity(0.3), thickness: 1),
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.tealAccent.withOpacity(0.3),
                  child: Icon(Icons.person),

                  backgroundImage: driverImage.isNotEmpty
                      ? NetworkImage(driverImage)
                      :null

                ),
                const SizedBox(width: 10),
                Text(
                  driverName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(width: 6,),
                Row(
                  children: [
                    Opacity(opacity: 0.5,
                    child: Text("$rating")),
                    Icon(Icons.star_rounded,color: Colors.yellow,size: 12,),
                  ],
                ),
                Spacer(),
                Icon(Icons.arrow_forward_ios_outlined,color: Colors.grey,)
              ],
            )
          ],
        )
      ),
    );
  }
  Widget _verticalLine({Color color = Colors.grey}) {
    return Container(
      width: 2,
      height: 20,
      color: color,
    );
  }
  Widget FieldInfo({required IconData icon,required String text}){
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(icon,size: 24,color: Colors.black,),
        SizedBox(width: 6,),
        Flexible(
          child: Opacity(
            opacity: 0.6,
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
          ),
        ),


      ],
    );
  }
}
