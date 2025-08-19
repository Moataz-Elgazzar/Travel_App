import 'package:flutter/material.dart';
import 'package:travel_app/core/color.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      color: Appcolor.cardcolor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Icon(Icons.home, size: 30, color: Appcolor.textcolor),
          Icon(Icons.explore, size: 30, color: Appcolor.bgcolor),
          Icon(Icons.access_time, size: 30, color: Appcolor.textcolor),
          Icon(Icons.person, size: 30, color: Appcolor.textcolor),
        ],
      ),
    );
  }
}
