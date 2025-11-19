import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
 AppBar appbar() {
    return AppBar(
      bottomOpacity: 0.5,
      backgroundColor: Colors.green[400],
      foregroundColor: Colors.white,
      elevation: 0,
      shadowColor: Colors.lightGreen,
      centerTitle: true,
      title: SizedBox(
        height: 27,
        child: Marquee(
          text:
              "🙏 कृषिसाथी एप आधुनिक खेती, सल्लाह र बजार जानकारी तपाईंको हातमा",
          style: TextStyle(fontWeight: FontWeight.w600),
          scrollAxis: Axis.horizontal,
          blankSpace: 10,
          velocity: 50.0,
          pauseAfterRound: Duration(seconds: 0),
          startPadding: 10,
          accelerationCurve: Curves.linear,
          accelerationDuration: Duration(seconds: 3),
          decelerationCurve: Curves.easeOut,
          decelerationDuration: Duration(seconds: 1),
          numberOfRounds: 100,
        ),
      ),
    );
 }