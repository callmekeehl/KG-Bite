import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/colors.dart';

class PopularCard extends StatelessWidget {
  const PopularCard({super.key, required this.price, required this.image, required this.name, required this.text});

  final String name;
  final String image;
  final int price;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: 9.w),
          height: 140.h,
          width: 340.w,
          decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(30.r)
          ),
        ),
        Positioned(
            top: 30.h,
            child: Container(
              height: 110.h,
              width: 340.w,
              decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(30.r)
              ),
            )),
        Positioned(
            right: 10.w,
            child: Container(
              height: 130.h,
              width: 130.w,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover)
              ),
            )),
        Positioned(
          bottom: 30.h,
            left: 20.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.bold),),
                Text("\$" + price.toString(), style: TextStyle(color: Colors.white, fontSize: 15.sp),),
                Text(text, style: TextStyle(color: Colors.white, fontSize: 13.sp, height: 1),)
              ],))
      ],
    );
  }
}
