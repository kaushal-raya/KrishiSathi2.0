import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:krishi_sathi/_login_Signup/Signup.dart';
import 'package:krishi_sathi/_screens/Navigation/NavigationIcons.dart';
import 'package:krishi_sathi/mehtods/FIELDS.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.black.withOpacity(0.4),
              image: DecorationImage(
                image: AssetImage('assets/images/bg4.png'),
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.7),
                  BlendMode.darken,
                ),

                fit: BoxFit.fill,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "प्रवेश ",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  h_sizedbox(15),
                  FIELDS("प्रयोगकर्ता नाम", false, namecontroller),
                  h_sizedbox(14),
                  FIELDS("पासवर्ड", true, passwordcontroller),
                  h_sizedbox(15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        onPressed: () {
                          String name = namecontroller.text;
                          String password = passwordcontroller.text;
                          if (name.isEmpty || password.isEmpty) {
                            Fluttertoast.showToast(
                              msg: "कृपया माथिका सबै विवरणहरू भर्नुहोस्। ",
                              gravity: ToastGravity.BOTTOM,
                              fontSize: 25,
                              textColor: Colors.white,
                              toastLength: Toast.LENGTH_LONG,
                              backgroundColor: Colors.green,
                            );
                          } else if (name == "user" && password == "user@123") {
                            Fluttertoast.showToast(msg: "Login Sucessfull");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) {
                                  return NavigationIcons();
                                },
                              ),
                            );
                          }
                        },
                        child: Text(
                          "लगइन",
                          style: TextStyle(
                            fontSize: 22,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "के तपाईं नयाँ प्रयोगकर्ता हुनुहुन्छ? भने तल क्लिक गर्नुहोस्।",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 15),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) {
                                return signup();
                              },
                            ),
                          );
                        },
                        child: Text(
                          "नयाँ खाता बनाउनुहोस्",
                          style: TextStyle(color: Colors.white, fontSize: 21),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.only(top: 20, right: 15, left: 15),
            width: double.infinity,
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                Icon(
                  Icons.grass,
                  size: 55,
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
                Divider(color: Colors.white, thickness: 2),
                Text(
                  "कृषि साथी एपमा स्वागत छ!",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  child: Text(
                    "हाम्रो सेवा प्राप्त गर्न तल लगइन गर्नुहोस्।",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
