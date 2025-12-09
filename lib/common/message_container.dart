import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cupertino_icons/cupertino_icons.dart';
import 'package:get/get.dart';
import 'package:gotogether/GetTogether/screens/chats/Chats.dart';

class MessageContainer extends StatelessWidget {
  const MessageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          right: 0,
          top: 40,
          child: IconButton(
            onPressed: () {
              Get.to(Chats());
            },
            icon: Icon(
              CupertinoIcons.paperplane_fill,
              size: 25,
              color: Colors.blue,

            ),
          ),
        ),
        //message notification icon
        Positioned(
          right: 5,
          top: 41,
          child: Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
            constraints: BoxConstraints(
              minWidth: 12,
              minHeight: 12,
            ),
            child: Center(
              child: Text(
                '0', // your notification count
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
