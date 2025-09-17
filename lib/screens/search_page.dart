import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resto_app/constants/colors.dart';
import 'package:resto_app/screens/detail_screen.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  final List<FoodItem> foodItems = [
    FoodItem(
      name: "Chicken Teriyaki\nDrumsticks",
      price: "\$158",
      rating: "4.9",
      time: "30 mins",
      image: "assets/images/teriyaki_drumstick.png",
      isFavorite: false,
    ),
    FoodItem(
      name: "Teriyaki Chicken\nwith Broccoli",
      price: "\$142",
      rating: "4.8",
      time: "25 mins",
      image: "assets/images/teriyaki_chicken.png",
      isFavorite: true,
    ),
    FoodItem(
      name: "Classic Chicken\nPot Pie",
      price: "\$165",
      rating: "4.7",
      time: "35 mins",
      image: "assets/images/classic_chicken_pie.png",
      isFavorite: false,
    ),
    FoodItem(
      name: "Japanese Fried\nChicken",
      price: "\$178",
      rating: "4.9",
      time: "28 mins",
      image: "assets/images/japanese_fried_chicken.png",
      isFavorite: false,
    ),
    FoodItem(
      name: "Buffalo Wings\nCombo",
      price: "\$189",
      rating: "4.6",
      time: "20 mins",
      image: "assets/images/buffalo_wings.png",
      isFavorite: true,
    ),
    FoodItem(
      name: "Spicy Chicken\nNoodles",
      price: "\$156",
      rating: "4.8",
      time: "32 mins",
      image: "assets/images/chicken_noodles.png",
      isFavorite: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: greyColor,
      appBar: AppBar(
        backgroundColor: greyColor,
        title: Text(
          "Search",
          style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            // Search Bar
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: TextFormField(
                      enabled: true,
                      cursorColor: primaryColor,
                      decoration: InputDecoration(
                        hintText: "search for foods",
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Container(
                  height: 60.h,
                  width: 60.w,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: IconButton(
                    onPressed: () {
                    },
                    icon: SvgPicture.asset(
                      "assets/icons/search.svg",
                      color: Colors.white,
                      height: 25.h,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            // Grid View
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15.w,
                  mainAxisSpacing: 15.h,
                  childAspectRatio: 0.75, //card height control
                ),
                itemCount: foodItems.length,
                itemBuilder: (context, index) {
                  return FoodCard(
                    foodItem: foodItems[index],
                    onFavoritePressed: () {
                      setState(() {
                        foodItems[index].isFavorite = !foodItems[index].isFavorite;
                      });
                    },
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

// Food Item Model
class FoodItem {
  final String name;
  final String price;
  final String rating;
  final String time;
  final String image;
  bool isFavorite;

  FoodItem({
    required this.name,
    required this.price,
    required this.rating,
    required this.time,
    required this.image,
    required this.isFavorite,
  });
}

// Food Card Widget
class FoodCard extends StatelessWidget {
  final FoodItem foodItem;
  final VoidCallback onFavoritePressed;

  const FoodCard({
    super.key,
    required this.foodItem,
    required this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>{
        Navigator.push(context, MaterialPageRoute(builder: (context)=> DetailScreen(name: foodItem.name, image: foodItem.image, price: foodItem.price, description: foodItem.name))
        )},
      child: Stack(
        children: [
          // Main Card Container
          Container(
            decoration: BoxDecoration(
              color: Colors.transparent,
            ),
          ),

          // White Background Card
          Positioned(
            top: 50.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),

          // Food Image
          Positioned(
            top: 0,
            left: 15.w,
            right: 15.w,
            child: Container(
              height: 155.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                image: DecorationImage(
                  image: AssetImage(foodItem.image),
                  fit: BoxFit.fitHeight,
                ),
              ),
            ),
          ),

          // Content
          Positioned(
            bottom: 15.h,
            left: 10.w,
            right: 10.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  foodItem.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      foodItem.price,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: onFavoritePressed,
                      child: SvgPicture.asset(
                        "assets/icons/favorite.svg",
                        color: foodItem.isFavorite ? Colors.red : Colors.grey,
                        height: 20.h,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 5.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "⭐️",
                          style: TextStyle(fontSize: 12.sp),
                        ),
                        Text(
                          foodItem.rating,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14.r,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          foodItem.time,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}