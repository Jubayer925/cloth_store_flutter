import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../screen/order_details_screen.dart';

class OrderInfoCard extends StatelessWidget {
  final String orderDate;
  final String orderId;
  final String deliveryAddress;
  final String phoneNumber;
  final String deliveryStatus;

  const OrderInfoCard({
    super.key,
    required this.orderDate,
    required this.orderId,
    required this.deliveryAddress,
    required this.phoneNumber,
    required this.deliveryStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(width: 1, color: const Color(0xffF0F0F0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              "Order Info",
              style: AppTextStyle.style(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textColor,
              ),
            ),

            SizedBox(height: 12.h),
            Container(
              height: 0.8.h,
              width: double.infinity,
              color: const Color(0xfff0f0f0),
            ),
            SizedBox(height: 12.h),

            // Order Date
            KeyValueTextRow(
              k: "Order Date",
              v: orderDate,
            ),

            SizedBox(height: 12.h),

            // Order ID
            KeyValueTextRow(
              k: "Order ID",
              v: orderId,
            ),

            SizedBox(height: 12.h),

            // Delivery Address
            KeyValueTextRow(
              k: "Delivery Address",
              v: deliveryAddress,
            ),

            SizedBox(height: 12.h),

            // Phone Number
            KeyValueTextRow(
              k: "Phone number",
              v: phoneNumber,
            ),

            SizedBox(height: 12.h),

            // Delivery Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Delivery Status",
                  style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor,
                  ),
                ),
                Container(
                  height: 26.h,
                  width: 70.w,
                  decoration: BoxDecoration(
                    color: const Color(0xff25c876).withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      deliveryStatus,
                      style: AppTextStyle.style(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xff25c876),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
