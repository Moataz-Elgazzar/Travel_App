import 'package:flutter/material.dart';
import 'package:travel_app/core/color.dart';
import 'package:travel_app/pages/selecttrip.dart';
import 'package:travel_app/widget/bottom_bar.dart';

class Trip extends StatefulWidget {
  const Trip({super.key});

  @override
  State<Trip> createState() => _TripState();
}

int counter = 1;

class _TripState extends State<Trip> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.secondarycolor,
      appBar: AppBar(
        backgroundColor: Appcolor.bgcolor,
        leading: Icon(Icons.more_horiz_rounded, size: 40, color: Appcolor.cardcolor),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Icon(Icons.account_circle, size: 30, color: Appcolor.cardcolor),
          ),
        ],
      ),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Appcolor.bgcolor,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
                ),
                height: 250,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 55, top: 30),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 25),
                          child: Text('Hi, Ali', style: TextStyle(color: Appcolor.cardcolor, fontSize: 15)),
                        ),
                        Text(
                          'Bus',
                          style: TextStyle(color: Appcolor.cardcolor, fontSize: 40, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 130,
                left: 30,
                right: 30,
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.only(left: 5, right: 5),
                      width: 350,
                      height: 170,
                      decoration: BoxDecoration(color: Appcolor.cardcolor, borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          Column(
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20, right: 10, top: 10),
                                      child: Icon(Icons.telegram, color: Appcolor.iconcolor, size: 30),
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(right: 50),
                                          child: Text(
                                            'FROM',
                                            style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        Text(
                                          'Location 1',
                                          style: TextStyle(color: Appcolor.bgcolor, fontSize: 18, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 30),
                                child: Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(left: 20, right: 10),
                                        child: Container(
                                          decoration: BoxDecoration(color: Appcolor.bgcolor, shape: BoxShape.circle),
                                          child: Padding(
                                            padding: const EdgeInsets.all(3),
                                            child: Icon(Icons.location_on, color: Appcolor.cardcolor, size: 18),
                                          ),
                                        ),
                                      ),
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(right: 70),
                                            child: Text(
                                              'TO',
                                              style: TextStyle(color: Appcolor.textcolor, fontSize: 15, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          Text(
                                            'Location 2',
                                            style: TextStyle(color: Appcolor.bgcolor, fontSize: 18, fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 90),
                            child: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(color: Appcolor.bgcolor, shape: BoxShape.circle),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.arrow_upward, color: Appcolor.cardcolor, size: 22),
                                    Icon(Icons.arrow_downward, color: Appcolor.cardcolor, size: 22),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 100),
          Container(
            width: 350,
            height: 170,
            decoration: BoxDecoration(color: Appcolor.cardcolor, borderRadius: BorderRadius.circular(20)),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 70),
                        child: Text(
                          'PASSENGER',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Appcolor.textcolor),
                        ),
                      ),
                      SizedBox(width: 87),
                      Text(
                        'TYPE',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Appcolor.textcolor),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 5, left: 30),
                      child: Icon(Icons.circle, color: Appcolor.iconcolor, size: 35),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Appcolor.iconcolor),
                      child: IconButton(
                        onPressed: () {
                          if (counter > 1) {
                            setState(() {
                              counter--;
                            });
                          }
                        },
                        icon: Icon(Icons.remove, color: Appcolor.cardcolor, size: 10),
                        padding: EdgeInsets.all(1),
                      ),
                    ),
                    SizedBox(width: 5),
                    Text(
                      counter < 10 ? '0$counter' : counter.toString(),
                      style: TextStyle(color: Appcolor.bgcolor, fontWeight: FontWeight.bold, fontSize: 30),
                    ),
                    SizedBox(width: 5),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Appcolor.iconcolor),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            counter++;
                          });
                        },
                        icon: Icon(Icons.add, color: Appcolor.cardcolor, size: 10),
                        padding: EdgeInsets.all(1),
                      ),
                    ),
                    SizedBox(width: 90),
                    Text(
                      'TYPE',
                      style: TextStyle(color: Appcolor.bgcolor, fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 70, top: 10),
                    child: Text(
                      'DEPART',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Appcolor.textcolor),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 5, left: 30),
                      child: Icon(Icons.circle, color: Appcolor.bgcolor, size: 35),
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Sun 3 Jun 2021',
                      style: TextStyle(color: Appcolor.bgcolor, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 50),
          SizedBox(
            width: 250,
            height: 70,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Appcolor.bgcolor),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Selecttrip()));
              },
              child: Text('SEARCH', style: TextStyle(color: Appcolor.cardcolor, fontSize: 25)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomBar(),
    );
  }
}
