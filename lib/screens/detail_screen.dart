import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:resto_app/constants/colors.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.name, required this.image, required this.price, required this.description});

  final String name;
  final String image;
  final String price;
  final String description;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Pink/Red background
          Container(
            decoration: BoxDecoration(
                color: primaryColor
            ),
          ),
          // Food image (positioned in the curved area)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.1,
            left: MediaQuery.of(context).size.width * 0.1,
            right: MediaQuery.of(context).size.width * 0.1,
            child: Container(
              height: 350.h,
              width: 350.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: ClipOval(
                child: Container(
                  height: 300.h,
                  width: 300.w,
                  padding: EdgeInsets.all(15.w),
                  child: Image.asset(
                    widget.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // White bottom container with custom curved top
          Positioned(
            bottom: 0,
            child: ClipPath(
              clipper: WaveClipper(),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.65,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 80.h,
                    left: 20.w,
                    right: 20.w,
                    bottom: 20.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Title
                          Text(
                            widget.name,
                            style: TextStyle(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          // Price
                          Text(
                            widget.price,
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: 15.h),

                      // Rating and other info
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange, size: 20.sp),
                          Text(
                            " 4.9",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 20.w)
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined, color: Colors.grey, size: 18.sp),
                              Text(
                                " 1,2 km",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  color: Colors.grey,
                                ),
                              ),

                            ],
                          ),
                          SizedBox(width: 10.w
                            ,),
                          Row(
                            children: [
                              Icon(Icons.access_time, color: Colors.grey, size: 18.sp),
                              Text(
                                " 30 mins",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  color: Colors.grey,
                                ),
                              ),

                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),


                      SizedBox(height: 20.h),

                      // Ingredients section
                      Text(
                        "Ingredients",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      Text(
                        "Chicken teriyaki is made with boneless chicken thighs glazed in a sweet and savory teriyaki sauce made from soy sauce, mirin, sake and a traditional ingredient called... ",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.grey.shade700,
                          height: 1.4,
                        ),
                      ),

                      Spacer(),

                      // Add to cart section
                      Row(
                        children: [
                          // Quantity selector
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: primaryColor),
                              borderRadius: BorderRadius.circular(25.r),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: _decrement,
                                  icon: Icon(Icons.remove, color: primaryColor),
                                ),
                                Text(
                                  number.toString(),
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                IconButton(
                                  onPressed: _increment,
                                  icon: Icon(Icons.add, color: primaryColor),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(width: 20.w),

                          // Add to cart button
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                padding: EdgeInsets.symmetric(vertical: 15.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.r),
                                ),
                              ),
                              child: Text(
                                "Add to cart",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),



          // Back button
          Positioned(
            top: 50.h,
            left: 20.w,
            child: SafeArea(
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                    size: 30.sp,
                  ),
                ),
              ),
            ),
          ),

          // Favorite button
          Positioned(
            top: 50.h,
            right: 20.w,
            child: SafeArea(
              child: GestureDetector(
                onTap: () {
                  // Handle favorite
                },
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                    size: 30.sp,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

   int number = 0;

  void _increment(){
    setState(() {
      number++;
    });
  }
  void _decrement(){
    setState(() {
      number--;
    });
  }
}

// Custom Wave Clipper
class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start from bottom left
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 80);

    // Create the wave/curve at the top
    var firstControlPoint = Offset(size.width * 0.75, 0);
    var firstEndPoint = Offset(size.width * 0.5, 40);
    var secondControlPoint = Offset(size.width * 0.25, 80);
    var secondEndPoint = Offset(0, 40);

    path.quadraticBezierTo(
        firstControlPoint.dx,
        firstControlPoint.dy,
        firstEndPoint.dx,
        firstEndPoint.dy
    );

    path.quadraticBezierTo(
        secondControlPoint.dx,
        secondControlPoint.dy,
        secondEndPoint.dx,
        secondEndPoint.dy
    );

    path.lineTo(0, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}