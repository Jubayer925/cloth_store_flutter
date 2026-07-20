import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/marketplace/view/widget/order_summary_card.dart';
import 'package:juanortega_flutter/features/marketplace/view/widget/shipping_info_card.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';

import '../../../../util/app_images/app_images.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../controller/marketplace_controller.dart';
import '../widget/checkout_item_card.dart';

class CheckoutScreen extends StatelessWidget {
  static const routeName = '/checkout';
   CheckoutScreen({super.key});

  final MarketplaceController controller = Get.find<MarketplaceController>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController zipController = TextEditingController();
  final TextEditingController emailController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(child: Column(
        children: [
          SizedBox(height: 16.h,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(AppImages.blackBack, height: 32.h, width: 32.w,)
                ),
                SizedBox(width: 12.w,),
                Text(
                  "Checkout",
                  style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h,),
          Expanded(child: SingleChildScrollView(
            child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(
              children: [
                CheckoutProductCard(
                    controller: controller,
                  image: AppImages.demoShirt,
                  name: "Summer Fashion",
                  size: controller.selectedSize.value,
                  tag: "Everlane",
                  price: "\$80.00",
                ),
                SizedBox(height: 20.h,),
                ShippingInfoCard(
                    nameController: nameController,
                    phoneController: phoneController,
                    addressController: addressController,
                    cityController: cityController,
                    zipController: zipController,
                    emailController: emailController
                ),
                SizedBox(height: 20.h,),
                OrderSummaryCard(
                    subTotal: "\$70.00",
                    shipping: "\$10.00",
                    tax: "\$6.00",
                    total: "\$86.00"
                ),
                SizedBox(height: 48.h,),
                CommonRectangleButton(title: "Confirm & Pay \$94.00", onTap: () {}),
                SizedBox(height: 16.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "By completing this purchase, you agree to\nour Terms & Conditions",
                      textAlign: TextAlign.center,
                      style: AppTextStyle.style(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff99A1AF)),
                    ),
                  ],
                ),
                SizedBox(height: 31.h,),
              ],
            ),),
          ))
        ],
      )),
    );
  }
}

