import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Me!'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'lib/img/vher.jpg',
              width: 350,
              height: 350,
            ),
            const Text (
              'WAZZUUPPP ONCE !!!',
              style: TextStyle(fontSize: 36),
            ),
            const Text (
              '\nNAME: OLIVER G. DULATRE\n AGE:25 \n BIRTHDATE:April 16 2000 \n ADDRESS: GALICIA EXT, BANGKULASI, NAVOTAS CITY.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            )
          ], // children
        ), // for Column
      ), // for Center
    );
  }
}