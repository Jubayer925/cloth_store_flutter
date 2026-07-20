import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../controller/bottom_nav_controller.dart';

class BottomNav extends StatelessWidget {
  static const String routeName = '/bottomNavigationBar';

  const BottomNav({super.key});

  Widget _buildTabItem({
    required int index,
    required String icon,
    required String selectedIcon,
    required String label,
    required BottomNavController controller,
  }) {
    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;
      final color = isSelected ? AppColors.primaryColor : const Color(0xffA5ACA9);
      final style = AppTextStyle.style(
        fontSize: 12.sp,
        fontWeight: FontWeight.w400,
        color: color,
      );

      return GestureDetector(
        onTap: () => controller.onTabTap(index),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              isSelected ? selectedIcon : icon,
              height: 24,
              width: 24,
            ),
            SizedBox(height: 4),
            Text(label, style: style),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final BottomNavController controller = Get.put(BottomNavController());

    return Obx(() => Scaffold(
      body: controller.pages[controller.selectedIndex.value],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              offset: const Offset(0, -4),
              blurRadius: 10,
            ),
          ],
        ),
        child: BottomAppBar(
          color: AppColors.whiteColor,
          child: SizedBox(
            height: 85.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTabItem(
                    index: 0,
                    icon: AppImages.home,
                    selectedIcon: AppImages.homeFill,
                    label: "Home",
                    controller: controller,
                  ),
                  _buildTabItem(
                    index: 1,
                    icon: AppImages.closet,
                    selectedIcon: AppImages.closetFill,
                    label: "Closet",
                    controller: controller,
                  ),
                  _buildTabItem(
                    index: 2,
                    icon: AppImages.outfit,
                    selectedIcon: AppImages.outfitFill,
                    label: "Outfit",
                    controller: controller,
                  ),
                  _buildTabItem(
                    index: 3,
                    icon: AppImages.bag,
                    selectedIcon: AppImages.bagFill,
                    label: "Shop",
                    controller: controller,
                  ),
                  _buildTabItem(
                    index: 4,
                    icon: AppImages.profile,
                    selectedIcon: AppImages.profileFill,
                    label: "Profile",
                    controller: controller,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }
}
