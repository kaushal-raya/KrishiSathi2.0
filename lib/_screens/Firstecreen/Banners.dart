import 'package:flutter/material.dart';

class Banners extends StatelessWidget {
  const Banners({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double height = size.height;
    final double width = size.width;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 7.0),
      width: width * 0.6,
      height: 250,
      decoration: BoxDecoration(
        image: DecorationImage(
          colorFilter: ColorFilter.mode(Colors.white, BlendMode.darken),
          image: AssetImage('assets/images/banner.jpg'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
        shape: BoxShape.rectangle,
        backgroundBlendMode: BlendMode.darken,
        boxShadow: [
          BoxShadow(
            blurRadius: 5,
            color: Colors.white,
            offset: Offset.zero,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "कृषकको साथी, समृद्धिको बाटो।",
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 28,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      alignment: Alignment.bottomCenter,
    );
  }
}