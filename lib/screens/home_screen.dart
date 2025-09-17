import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:resto_app/constants/colors.dart';
import 'package:resto_app/widgets/categorie_card.dart';
import 'package:resto_app/widgets/popular_card.dart';

class HomeScreen extends StatefulWidget {
  _HomeScreenState createState() => _HomeScreenState();

  List <CategorieCard> _catlist = [
    CategorieCard(name: "Pizza", image: "assets/images/pizza.png"),
    CategorieCard(name: "Chicken", image: "assets/images/chicken.png"),
    CategorieCard(name: "Burgers", image: "assets/images/burger1.png"),
    CategorieCard(name: "Fries", image: "assets/images/fries.png"),
    CategorieCard(name: "Tacos", image: "assets/images/tacos.png")
  ];

  List <PopularCard> _popList = [
    PopularCard(name: "Spaghetti", image: "assets/images/spaghetti.png", price: 80, text: "A classic for a reason. Our spaghetti\nis cooked to a perfect al dente,",),
    PopularCard(name: "Cordon bleu", image: "assets/images/cordon_bleu.png", price: 100, text: "crispy chicken breast wrapped\naround savory ham and melted Swiss cheese",),
    PopularCard(name: "Chicken pot pie", image: "assets/images/classic_chicken_pie.png", price: 80, text: "hearty mix of tender chicken and\nvegetables in a creamy herb sauce,",)

  ];
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 40.h),
          child: Column(
            children: [
              Container(
                height: 80.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed: (){},
                      icon: SvgPicture.asset("assets/icons/menu.svg", height: 40.h,),
                    ),
                    Container(
                      height: 50.h,
                      width: 200.w,
                      decoration: BoxDecoration(
                          color: Colors.transparent
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.location_on_outlined, color: Colors.grey,),
                          Text("418 Michael Street", style: TextStyle(color: Colors.grey, fontSize: 16.sp),)
                        ],
                      ),
                    ),
                    Container(
                      height: 50.h,
                      width: 85.w,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset("assets/icons/notification.svg", height: 30.h,),
                          Container(
                            height: 50.h,
                            width: 50.w,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset("assets/icons/account.svg", height: 30.h,),
                          )
                        ],
                      ),
                    ),

                  ],
                ),
              ),
              Row(
                children: [
                  Text("Hi!! Chelsea", style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: Colors.grey),)
                ],
              ),
              Row(
                children: [
                  Text("Don't Wait, Order Your Food!", style: TextStyle(color: primaryColor, fontSize: 20.sp, fontWeight: FontWeight.bold, letterSpacing: -1.sp),)
                ],
              ),
              SizedBox(height: 25.h,),
              Container(
                padding: EdgeInsets.all(15.r),
                height: 210.h,
                decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(25.r)
                ),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Burgers with 10%\nDiscount", style: TextStyle(color: Colors.white, fontSize: 24.sp, fontWeight: FontWeight.bold, height: 1.1),),
                        Text("Enjoy our delicious burger\nat a lower price with ou\nspecial discount offer", style: TextStyle(color: Colors.white, fontSize: 17.sp, height: 1),),
                        Container(
                          height: 40.h,
                          width: 150.w,
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.r)
                          ),
                          child: ElevatedButton(onPressed: (){},
                              child: Text("Order Now", style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),)),
                        )
                      ],
                    ),
                    Container(
                      height: 217.h,
                      width: 140.w,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage("assets/images/burger2.png"),)
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),),
                  TextButton(onPressed: (){}, child: Text("See all", style: TextStyle(color: Colors.grey, fontSize: 16.sp),))
                ],
              ),
              SizedBox(height: 20.h,),
              SizedBox(
                height: 190.h,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget._catlist.length,
                    itemBuilder: (context, int index){
                      return widget._catlist[index];
                    }
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Categories", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.sp),),
                  TextButton(onPressed: (){}, child: Text("See all", style: TextStyle(color: Colors.grey, fontSize: 16.sp),))
                ],
              ),
              SizedBox(height: 140.h,
                child: ListView.builder(
                    itemCount: widget._popList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, int index){
                      return widget._popList[index];
                    }),)
            ],
          ),),
      )
    );
  }
  
}