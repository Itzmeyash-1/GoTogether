import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:gotogether/data/UserModel/citymodel.dart';
import 'package:gotogether/utils/Helper.dart';
class LocationGlasscard extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final IconData icon;
  final suggestionsCallback;
  final Function(CityModel) onSelected;
  const LocationGlasscard({super.key, required this.title, required this.controller, required this.icon, this.suggestionsCallback, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:Helper.isdark(context)? Colors.white.withOpacity(0.10):Colors.black.withOpacity(0.35),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Helper.isdark(context)? Colors.white.withOpacity(0.10):Colors.black.withOpacity(0.10),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:  TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color:Helper.isdark(context)? Colors.white: Colors.black)),

          const SizedBox(height: 10),
      TypeAheadField<CityModel>(
        suggestionsCallback: suggestionsCallback,

        builder: (context, textController, focusNode) {
          textController.addListener(() {
            if (controller.text != textController.text) {
              controller.text = textController.text;
            }
          });
          return TextField(
            controller: textController,  // IMPORTANT FIX
            focusNode: focusNode,
            style: TextStyle(
              color: Helper.isdark(context) ? Colors.white : Colors.black,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: Helper.isdark(context)
                  ? Colors.white.withOpacity(0.12)
                  : Colors.white.withOpacity(0.5),

              hintText: "Search city/town",
              hintStyle: TextStyle(
                color: Helper.isdark(context)
                    ? Colors.white70
                    : Colors.black.withOpacity(0.6),
              ),

              prefixIcon: Icon(
                icon,
                color: Helper.isdark(context) ? Colors.white : Colors.blue,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: Helper.isdark(context)
                      ? Colors.white38
                      : Colors.black26,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: Helper.isdark(context) ? Colors.white : Colors.blue,
                  width: 1.2,
                ),
              ),
            ),
          );
        },

        itemBuilder: (context, CityModel city) {
          return ListTile(
            leading: Icon(icon,
                color: Colors.blue),
            title: Text(
              city.name,
              style: TextStyle(
                  color: Helper.isdark(context)
                      ? Colors.white
                      : Colors.black),
            ),
          );
        },

        onSelected: (city) {
          controller.text = city.name; // update your main controller
          onSelected(city);
        },
      )

      ],
      ),
    );;
  }
}
