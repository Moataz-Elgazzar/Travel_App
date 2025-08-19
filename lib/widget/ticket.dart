import 'package:flutter/material.dart';
import 'package:travel_app/core/color.dart';

class Ticket extends StatelessWidget {
  const Ticket({super.key, required this.time, required this.departure, required this.price});

  final int time;
  final int departure;
  final int price;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 350,
      height: 200,
      decoration: BoxDecoration(color: Appcolor.cardcolor, borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Row(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.start,

            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.telegram, color: Appcolor.iconcolor, size: 30),
                  SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      decoration: BoxDecoration(color: Appcolor.bgcolor, shape: BoxShape.circle),
                      child: Padding(
                        padding: const EdgeInsets.all(3),
                        child: Icon(Icons.location_on, color: Appcolor.cardcolor, size: 18),
                      ),
                    ),
                  ),
                ],
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location 1',
                    style: TextStyle(color: Appcolor.bgcolor, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Date',
                    style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                  ),

                  Row(
                    children: [
                      Text(
                        'Location 2',
                        style: TextStyle(color: Appcolor.bgcolor, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Text(
                    'Date',
                    style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 30, top: 20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            'Travel Time:',
                            style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${time}min',
                            style: TextStyle(color: Appcolor.iconcolor, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            'Departure:',
                            style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${departure}min',
                            style: TextStyle(color: Appcolor.iconcolor, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            'Price:',
                            style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${price}EGP',
                            style: TextStyle(color: Appcolor.iconcolor, fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 70,
                        width: 170,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 20, top: 20),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Appcolor.bgcolor),
                            onPressed: () {},
                            child: Text('BUY TICKET', style: TextStyle(color: Appcolor.cardcolor, fontSize: 15)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
