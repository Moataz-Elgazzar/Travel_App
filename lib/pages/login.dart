import 'package:flutter/material.dart';
import 'package:travel_app/core/color.dart';
import 'package:travel_app/pages/trip.dart';

class login extends StatelessWidget {
  const login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFb38bee), Color(0xFFa07cdc), Color(0xFFba85f6)], begin: Alignment.topLeft, end: Alignment.bottomRight, stops: [.1, .1, 5]),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/Screenshot_2025-08-19_054220-removebg-preview.png'),
            Text(
              'Booking',
              style: TextStyle(color: Appcolor.cardcolor, fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  'Welcome!',
                  style: TextStyle(color: Appcolor.cardcolor, fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 20, 30, 20),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Username',
                  labelStyle: TextStyle(color: Appcolor.cardcolor),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Appcolor.cardcolor)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(30, 20, 30, 60),
              child: TextField(
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  labelStyle: TextStyle(color: Appcolor.cardcolor),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Appcolor.cardcolor)),
                ),
              ),
            ),
            SizedBox(
              width: 350,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Trip()));
                },
                child: Text(
                  'Log In',
                  style: TextStyle(color: Appcolor.bgcolor, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(height: 10),
            Text('Forget Password?', style: TextStyle(color: Appcolor.cardcolor)),
            SizedBox(height: 100),
            Text("Don't have an account?", style: TextStyle(color: Appcolor.cardcolor)),
            SizedBox(
              height: 50,
              width: 350,
              child: ElevatedButton(
                onPressed: () {},
                child: Text(
                  'Creat account',
                  style: TextStyle(color: Appcolor.bgcolor, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
