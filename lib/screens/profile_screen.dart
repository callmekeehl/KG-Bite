import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resto_app/constants/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Profile", style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),),
      ),
      backgroundColor: Colors.white,
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 130.h,
                width: 130.w,
                decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                ),
                child: SvgPicture.asset("assets/icons/account.svg"),
              ),
              SizedBox(height: 20.h,),
              Text("Alexia Johnson", style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500, color: primaryColor),),
              SizedBox(height: 20.h,),
              Row(
                children: [
                  Text("Personal information", style: TextStyle(color: Colors.grey, fontSize: 20.sp),)
                ],
              ),
              SizedBox(height: 20.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: greyColor
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Name", style: TextStyle(fontSize: 18.sp),),
                    Text("Alexia Johnson", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/edit.svg", color: primaryColor,))

                  ],
                ),
              ),
              SizedBox(height: 10.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: greyColor
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Email", style: TextStyle(fontSize: 18.sp),),
                    Text("alexia.johnson@example.com", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/edit.svg", color: primaryColor,))
                  ],
                ),
              ),
              SizedBox(height: 10.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    color: greyColor
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Phone", style: TextStyle(fontSize: 18.sp),),
                    Text("+1 (555) 234-5678", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/edit.svg", color: primaryColor,))
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Row(
                children: [
                  Text("Account", style: TextStyle(fontSize: 20.sp, color: Colors.grey),)
                ],
              ),
              SizedBox(height: 20.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                    width: 1.w,
                    color: Colors.grey
                  ),
                    color: Colors.transparent
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.description_outlined, color: primaryColor,),
                        Text("  Order History", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: primaryColor),),
                      ],
                    ),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/right_arrow.svg", color: primaryColor, height: 20.h,))
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                        width: 1.w,
                        color: Colors.grey
                    ),
                    color: Colors.transparent
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.credit_card_rounded, color: primaryColor,),
                        Text("  Payments Methods", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: primaryColor),),
                      ],
                    ),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/right_arrow.svg", color: primaryColor, height: 20.h,))
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                        width: 1.w,
                        color: Colors.grey
                    ),
                    color: Colors.transparent
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.location_on_outlined, color: primaryColor,),
                        Text("  Saved Addresses", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: primaryColor),),
                      ],
                    ),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/right_arrow.svg", color: primaryColor, height: 20.h,))
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                height: 70.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                        width: 1.w,
                        color: Colors.grey
                    ),
                    color: Colors.transparent
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.settings, color: primaryColor,),
                        Text("  Settings", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: primaryColor),),
                      ],
                    ),
                    IconButton(onPressed: (){},
                        icon: SvgPicture.asset("assets/icons/right_arrow.svg", color: primaryColor, height: 20.h,))
                  ],
                ),
              ),
              SizedBox(height: 40.h,),
              Container(
                height: 70.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(20.r)
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    )
                  ),
                  onPressed: (){},
                    child: Text("Logout", style: TextStyle(color: Colors.white, fontSize: 20),),),
              ),
              SizedBox(height: 10.h,),
              Text("You may be asked to confirm before logging out", style: TextStyle(fontSize: 16),)
            ],
          ),),
        )
    );
  }
}
