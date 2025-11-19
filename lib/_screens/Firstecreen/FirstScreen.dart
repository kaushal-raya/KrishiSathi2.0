import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:krishi_sathi/_login_Signup/login.dart';
import 'package:krishi_sathi/_screens/Firstecreen/Banners.dart';
import 'package:krishi_sathi/_screens/Firstecreen/QuickLists.dart';
import 'package:krishi_sathi/_screens/Firstecreen/Searchbar.dart';
import 'package:krishi_sathi/_screens/Firstecreen/WeatherScreen.dart';
import 'package:krishi_sathi/mehtods/appbar.dart';

class Firstscreen extends StatefulWidget {
  const Firstscreen({super.key});
  @override
  State<Firstscreen> createState() => _FirstscreenState();
}

class _FirstscreenState extends State<Firstscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
        ),
        backgroundColor: Colors.white,
        semanticLabel: "Drawer",
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 5.sp,
            children: [
              Column(
                children: [
                  Icon(
                    Icons.grass,
                    fontWeight: FontWeight.bold,
                    size: 69,
                    color: const Color.fromARGB(184, 76, 175, 79),
                  ),
                  Text(
                    "Krishi Sathi",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 30,
                      letterSpacing: -1,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Divider(height: 4, thickness: 6),
                  ListTile(
                    leading: Icon(Icons.home),
                    title: Text("Home"),
                    onTap: () {
                      return Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.store),
                    title: Text("Store"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) {
                            return Scaffold();
                          },
                        ),
                      );
                    },
                  ),
                  ListTile(leading: Icon(Icons.cloud), title: Text("Weather")),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 6.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shadowColor: Colors.black,
                                backgroundColor: Colors.green.shade500,
                              ),
                              onPressed: () {},
                              child: Text(
                                "Logout",
                                style: TextStyle(
                                  letterSpacing: -1,
                                  color: Colors.white,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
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
        ),
      ),
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 85,
            collapsedHeight: 75,
            pinned: true,
            automaticallyImplyLeading: false,
            elevation: 0,
            backgroundColor: Colors.transparent,
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.green,
                    Colors.lightGreen,
                    Colors.lightGreenAccent,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  transform: GradientRotation(3),
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    spreadRadius: 2,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
            ),
            title: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "कृषि साथी",
                    style: TextStyle(
                      fontSize: 27.sp,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black38,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
          ),
          SliverToBoxAdapter(child: Weatherscreen()),
          SliverToBoxAdapter(child: Quicklists()),
        ],
      ),
    );
  }
}
