import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:krishi_sathi/_login_Signup/login.dart';

class signup extends StatefulWidget {
  const signup({super.key});
  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  final TextEditingController usercontroller = TextEditingController();
  final TextEditingController passcontroller = TextEditingController();
  final TextEditingController confirmcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: AssetImage('assets/images/bg5.png'),
                fit: BoxFit.fill,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.6),
                  BlendMode.darken,
                ),
              ),
            ),
          ),
          // 🔹 Foreground content
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: usercontroller,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(18),
                    labelText: "प्रयोगकर्ता नाम",
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 25,
                      color: Colors.white,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    fillColor: Colors.white.withOpacity(0.2),
                    filled: true, // Makes it stand out from background
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: passcontroller,
                  obscureText: true,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(18),
                    hintText: "ram@123",
                    labelText: "पासवर्ड",
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 25,
                      color: Colors.white,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    fillColor: Colors.white.withOpacity(0.2),
                    filled: true,
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: confirmcontroller,
                  obscureText: true,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(18),
                    hintText: "ram@123",
                    fillColor: Colors.white.withOpacity(0.2),
                    labelText: "पासवर्ड पुन: पुष्टि गर्नुहोस्",
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 25,
                      color: Colors.white,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    filled: true,
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    String name = usercontroller.text;
                    String passsword = passcontroller.text;
                    String confirmpass = confirmcontroller.text;
                    if (name.isEmpty ||
                        passsword.isEmpty ||
                        confirmpass.isEmpty) {
                      Fluttertoast.showToast(
                        msg: " 🙏🏻 कृपया माथिका सबै विवरणहरू भर्नुहोस्। 🙏🏻",
                        fontSize: 25,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.green,
                      );
                    } else if (passsword.length < 8) {
                      Fluttertoast.showToast(
                        msg: "Password cant be shorter than 8 character",
                        fontSize: 22,
                        backgroundColor: Colors.green,
                      );
                    } else if (passsword != confirmpass) {
                      Fluttertoast.showToast(
                        msg:
                            "Confirm password is not matching with previous pass",
                        fontSize: 22,
                        backgroundColor: Colors.blue,
                        toastLength: Toast.LENGTH_LONG,
                        textColor: Colors.white,
                        gravity: ToastGravity.BOTTOM,
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) {
                            return login();
                          },
                        ),
                      );
                    }
                  },
                  // ignore: sort_child_properties_last
                  child: Text(
                    "दर्ता गर्नुहोस्",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          BackButton(
            color: Colors.white,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) {
                  return login();
                },
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.grass,
                color: Colors.white,
                size: 55,
                weight: 22,
                semanticLabel: "Krishi Sathi",
              ),
            ],
          ),

          Container(
            padding: EdgeInsets.only(right: 10, left: 10, top: 64),
            // ignore: sort_child_properties_last
            child: Column(
              children: [
                Divider(),
                Text(
                  "कृषि साथी एपमा दर्ता गर्नुहोस्!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  "हाम्रो परिवारमा नयाँ सदस्यको रूपमा तपाईंलाई स्वागत छ",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            alignment: Alignment.topCenter,
          ),
        ],
      ),
    );
  }
}
