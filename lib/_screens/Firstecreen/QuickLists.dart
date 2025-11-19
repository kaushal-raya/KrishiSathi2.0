import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Quicklists extends StatefulWidget {
  const Quicklists({super.key});

  @override
  State<Quicklists> createState() => _QuicklistsState();
}

class _QuicklistsState extends State<Quicklists> {
  @override
  Widget build(BuildContext context) {
    final List items = [
      "Today's Tip",
      "Services",
      "Soil Status",
      "Crop Suggestion",
    ];
    final List<Icon> iconss = [
      Icon(Icons.lightbulb, color: Colors.yellow),
      Icon(Icons.store),
      Icon(Icons.grass, color: Colors.green),
      Icon(Icons.trending_up),
    ];
    final List quicknotes = [
      "आज कृषि उत्पादन बढाउन सानो तर उपयोगी सुझाव यहाँ छ।",
      "किसानका दैनिक आवश्यकताका सेवा र सुविधा यसमा उपलब्ध छन्।",
      "तपाईँको खेतको माटोको स्वास्थ्य स्थिति यहाँ विस्तृत रूपमा देखिन्छ।",
      "हावापानी र माटोअनुसार उपयुक्त बालीको सुझाव यहाँ पाइन्छ।",
    ];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.sp, vertical: 10.sp),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  "Quick Insights",
                  style: TextStyle(
                    fontSize: 18.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 500.h,
              child: ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(9.sp),
                    margin: EdgeInsets.all(10),
                    height: 100.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          offset: Offset(0, 3),
                          blurRadius: 7,
                          spreadRadius: 5,
                        ),
                      ],
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    child: ListTile(
                      leading: (CircleAvatar(
                        backgroundColor: Colors.greenAccent.withOpacity(0.4),
                        child: iconss[index],
                      )),
                      title: Text(
                        items[index],
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 19.sp,
                        ),
                      ),
                      subtitle: Text(
                        quicknotes[index],
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
