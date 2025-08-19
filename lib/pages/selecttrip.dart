import 'package:flutter/material.dart';
import 'package:travel_app/core/color.dart';
import 'package:travel_app/widget/bottom_bar.dart';
import 'package:travel_app/widget/ticket.dart';

class Selecttrip extends StatelessWidget {
  const Selecttrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.secondarycolor,
      appBar: AppBar(
        foregroundColor: Appcolor.cardcolor,
        backgroundColor: Appcolor.bgcolor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        actions: [
          Icon(Icons.more_horiz_rounded, size: 40),
          Padding(padding: EdgeInsetsGeometry.only(right: 10)),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              color: Appcolor.bgcolor,
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
            ),
            child: Row(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Location 1',
                  style: TextStyle(color: Appcolor.cardcolor, fontSize: 25, fontWeight: FontWeight.bold),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_forward, color: Appcolor.cardcolor, size: 15),
                    Icon(Icons.arrow_back, color: Appcolor.cardcolor, size: 15),
                  ],
                ),
                Text(
                  'Location 2',
                  style: TextStyle(color: Appcolor.cardcolor, fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              clipBehavior: Clip.none,
              children: [Positioned(bottom: 60, left: 30, right: 30, child: Ticket(time: 30, departure: 15, price: 150))],
            ),
          ),

          Padding(padding: const EdgeInsets.only(bottom: 60), child: Ticket(time: 20, departure: 25, price: 250)),
        ],
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
