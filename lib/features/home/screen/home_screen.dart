import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/ai_outfit/presentation/screens/ai_outfit_builder_screen.dart';
import 'package:juanortega_flutter/features/home/widget/recent_items.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../bottom_nav/widget/chose_option_bottomsheet.dart';
import '../widget/ai_outfit_cards.dart';
import '../widget/home_app_bar.dart';
import '../widget/recent_outfits.dart';
import '../widget/weather_widget.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

     List<Map<String, String>>outfits = [
      {"image" : AppImages.demoOutfit},
      {"image" : AppImages.demoOutfit},
      {"image" : AppImages.demoOutfit},
      {"image" : AppImages.demoOutfit},
    ];

     List<Map<String, String>>items = [
       {"image" : AppImages.demoShirt},
       {"image" : AppImages.demoShirt},
       {"image" : AppImages.demoShirt},
       {"image" : AppImages.demoShirt},
     ];

    return Scaffold(
      backgroundColor: AppColors.whiteColor,

      floatingActionButton: AnimatedSlide(
        offset: Offset.zero,
        duration: const Duration(milliseconds: 250),
        child: AnimatedOpacity(
          opacity: 1.0,
          duration: const Duration(milliseconds: 200),
          child: Transform.translate(
            offset: const Offset(0, 0),
            child: GestureDetector(
              onTap: () {
                showCustomBottomSheet(context);
              },
              child: SizedBox(
                height: 60.h,
                width: 60.w,
                child: SvgPicture.asset(AppImages.navPlus),
              ),
            ),
          ),
        ),
      ),


      body: Column(
        children: [
          HomeAppBar(),
          Expanded(
              child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 20.h,
                ),
                WeatherWidget(
                  location: "Dhaka, Bangladesh",
                  date: "Monday, July 20",
                  temp: "60",
                ),
                SizedBox(
                  height: 20.h,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Smart Style Zone",
                    style: AppTextStyle.style(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textColor),
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                AiOutfitCards(
                  onBuilderTap: () { Get.toNamed(AiOutfitBuilderScreen.routeName);},
                  onRateTap: () {},
                ),
                SizedBox(
                  height: 20.h,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recent Outfits",
                        style: AppTextStyle.style(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor),
                      ),
                      SvgPicture.asset(AppImages.arrowRight, height: 24.h, width: 24.w,),
                    ],
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                RecentOutfitsList(outfits: outfits),
                SizedBox(
                  height: 20.h,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recently Added Items",
                        style: AppTextStyle.style(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textColor),
                      ),
                      SvgPicture.asset(AppImages.arrowRight, height: 24.h, width: 24.w,),
                    ],
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                RecentAddedItems(items: items),
                SizedBox(
                  height: 26.h,
                ),
              ],
            ),
          ))
        ],
      ),
    );
  }
}

