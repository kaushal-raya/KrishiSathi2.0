import 'dart:ffi';

import 'package:flutter/material.dart';

TextField FIELDS(String name, bool result, TextEditingController _controller) {
  return TextField(
    
    obscureText: result,
    controller: _controller,
    decoration: InputDecoration(
      contentPadding: EdgeInsets.all(20),
      fillColor: Colors.white.withOpacity(0.7),
      filled: true,
      labelText: name,
      hintText: "Ram",
      hintStyle: TextStyle(color: Colors.black),
      labelStyle: TextStyle(
        color: Colors.black,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      border: OutlineInputBorder(
        borderSide: BorderSide(
          width: 2.5,
          color: Colors.black,
          style: BorderStyle.solid,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
    ),
  );
}
SizedBox h_sizedbox(double height) {
  return SizedBox(height: height);
}
// child: SizedBox(
                        
                        
//                         Pageview {return PageView.builder(
//                           scrollDirection: Axis.horizontal,
//                           controller: _controller,
//                           itemCount: pictures.length,
//                           itemBuilder: (context, index) {
//                             final photos = pictures[index];
//                             return InkWell(
//                               onTap: () {
//                                 Fluttertoast.showToast(
//                                   msg: "Wait Nigga",
//                                   gravity: ToastGravity.CENTER,
//                                   fontSize: 25,
//                                 );
//                               },
//                               child: Padding(
//                                 padding: EdgeInsets.all(15),
//                                 child: Container(
//                                   decoration: BoxDecoration(
//                                     image: DecorationImage(
//                                       image: AssetImage(photos.image),
//                                       fit: BoxFit.cover,
//                                       colorFilter: ColorFilter.mode(
//                                         Colors.black.withOpacity(0.7),
//                                         BlendMode.darken,
//                                       ),
//                                     ),
//                                     color: Colors.red,
//                                     borderRadius: BorderRadius.circular(16),
//                                     border: BoxBorder.all(
//                                       color: Colors.white,
//                                       width: 2,
//                                     ),
//                                   ),
//                                   alignment: Alignment.bottomLeft,

//                                   child: Padding(
//                                     padding: EdgeInsetsGeometry.all(15),
//                                     child: Text(
//                                       textAlign: TextAlign.justify,
//                                       photos.name,
//                                       style: TextStyle(
//                                         textBaseline: TextBaseline.ideographic,
//                                         color: Colors.white,
//                                         overflow: TextOverflow.fade,
//                                         fontSize: 17,
//                                         fontWeight: FontWeight.w800,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       );}

