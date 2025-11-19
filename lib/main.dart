import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:krishi_sathi/_login_Signup/login.dart';
void main() {
  runApp(
    ScreenUtilInit(
      designSize: Size(360, 690),
      builder: (context, child) {
        return MaterialApp(debugShowCheckedModeBanner: false, home: login());
      },
    ),
  );
}