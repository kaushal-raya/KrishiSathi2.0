import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:krishi_sathi/_screens/Firstecreen/FirstScreen.dart';
import 'package:krishi_sathi/_screens/Firstecreen/WeatherScreen.dart';

class NavigationIcons extends StatefulWidget {
  const NavigationIcons({super.key});

  @override
  State<NavigationIcons> createState() => _NavigationIconsState();
}

class _NavigationIconsState extends State<NavigationIcons> {
  int _selectedindex = 0;
  final List<Widget> screens = [
    Firstscreen(),
    Scaffold(appBar: AppBar(title: Text("SECOND SCREEN"))),
    Weatherscreen(),
    Scaffold(),
  ];
  void currentscreen(int index) {
    setState(() {
      _selectedindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedindex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(50),
            topRight: Radius.circular(50),
            bottomLeft: Radius.circular(50),
            bottomRight: Radius.circular(50),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.green.withOpacity(1),
            landscapeLayout: BottomNavigationBarLandscapeLayout.spread,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            enableFeedback: true,
            elevation: 5,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.black,
            currentIndex: _selectedindex,
            onTap: currentscreen,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home, size: 25, weight: 2),
                activeIcon: Icon(Icons.home_filled),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.store, size: 25),
                label: "सेवा",
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.cloud, size: 25),
                label: "मौसम",
                icon: Icon(Icons.cloud_circle_rounded),
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_2, size: 25),
                label: "प्रोफाइल",
                activeIcon: Icon(Icons.person),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
