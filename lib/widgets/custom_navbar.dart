import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resto_app/constants/colors.dart';
import 'package:resto_app/screens/cart_screen.dart';
import 'package:resto_app/screens/home_screen.dart';
import 'package:resto_app/screens/profile_screen.dart';
import 'package:resto_app/screens/search_page.dart';

class CustomNavbar extends StatefulWidget {
  const CustomNavbar({super.key});

  @override
  State<CustomNavbar> createState() => _CustomNavbarState();
}

class _CustomNavbarState extends State<CustomNavbar> {

  int _selectedIndex = 0;
  List <Widget> _pageList = [
    HomeScreen(),
    SearchPage(),
    CartScreen(),
    ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pageList[_selectedIndex],
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        height: 80.h,
        margin: EdgeInsets.only(bottom: 10.h),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r)
          ),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem("assets/icons/home.svg", 0),
            _buildNavItem("assets/icons/search.svg", 1),
            _buildNavItem("assets/icons/cart.svg", 2),
            _buildNavItem("assets/icons/profile.svg", 3)
          ],
        ),
      ),
    );
  }

  void _selectPage(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  _buildNavItem(String icon, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () => _selectPage(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 2.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _selectedIndex == index ? primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(1.r),
              ),
            ),
            SizedBox(height: 8.h),
            SvgPicture.asset(
              icon,
              height: 40.h,
              width: 40.w,
              color: _selectedIndex == index ? primaryColor : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}