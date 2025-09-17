import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/colors.dart';

class CategorieCard extends StatelessWidget {
  const CategorieCard({super.key, required this.name, required this.image});

  final String name;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170.h,
      width: 170.w,
      child: Column(
        children: [
          Container(
            height: 160.h,
            width: 160.w,
            decoration: BoxDecoration(
                color: greyColor,
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
            ),
          ),
          Text(name, style: TextStyle(fontSize: 18.sp, color: Colors.grey),)
        ],
      )
    );
  }
}
