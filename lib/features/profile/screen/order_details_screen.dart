import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/profile/widget/payment_summary_card.dart';
import 'package:juanortega_flutter/features/profile/widget/product_item_card.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../widget/order_info_card.dart';

class OrderDetailsScreen extends StatelessWidget {
  static const routeName = '/orderDetails';
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
          child: Column(
        children: [
          SizedBox(
            height: 16.h,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: SvgPicture.asset(
                      AppImages.blackBack,
                      height: 32.h,
                      width: 32.w,
                    )),
                SizedBox(
                  width: 12.w,
                ),
                Text(
                  "Order Details",
                  style: AppTextStyle.style(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textColor),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 16.h,
          ),
          Container(
            height: 1.h,
            width: double.infinity,
            color: Color(0xffF2F2F2),
          ),
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  OrderInfoCard(
                    orderDate: "15 July 2025, 10:00 AM",
                    orderId: "#BOK 782 085",
                    deliveryAddress: "123 main road, Mirpur",
                    phoneNumber: "+8801324567890",
                    deliveryStatus: "Delivered",
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  ProductItemCard(
                      image: AppImages.demoShirt,
                      title: "Summer Fashion",
                      description: "Summer Fashion by Everlane brings a clean, modern, and effortlessly stylish look designed for warm-weather comfort. Crafted from ligh",
                      quantity: "1",
                      price: "\$ 39.00"
                  ),
                  SizedBox(
                    height: 16.h,
                  ),
                  PaymentSummaryCard(
                      subTotal: "\$ 39.00",
                      vat: "\$ 39.00",
                      shipping: "\$ 39.00",
                      total: "\$ 39.00")
                ],
              ),
            ),
          ))
        ],
      )),
    );
  }
}

class KeyValueTextRow extends StatelessWidget {
  final String k;
  final String v;
  const KeyValueTextRow({
    super.key,
    required this.k,
    required this.v,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          k,
          style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textColor),
        ),
        Text(
          v,
          style: AppTextStyle.style(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textColor),
        ),
      ],
    );
  }
}
