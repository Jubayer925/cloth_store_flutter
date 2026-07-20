import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/profile/controller/order_controller.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';

class OrderStatus extends StatelessWidget {
  final String text;
  const OrderStatus({
    super.key,
    required this.controller, required this.text,
  });

  final OrderController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => GestureDetector(
      onTap: () {
        controller.toggleSelected(text);
      },
      child: Container(
        height: 32.h,
        decoration: BoxDecoration(
          color: controller.selected.value == text? AppColors.primaryColor : Color(0xffF7F7F7),
          border: Border.all(width: 1, color: controller.selected.value == text? Colors.transparent : Color(0xffE5E5E5)),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              controller.selected.value == text? SvgPicture.asset(AppImages.whiteCheck, height: 12.h, width: 12.w,) : SizedBox(),
              controller.selected.value == text? SizedBox(width: 6.w,) : SizedBox(),
              Text(
                text,
                textAlign: TextAlign.center,
                style: AppTextStyle.style(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: controller.selected.value == text? AppColors.whiteColor : AppColors.textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
