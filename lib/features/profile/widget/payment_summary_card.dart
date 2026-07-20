import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../util/app_colors/app_colors.dart';
import '../../../util/text_style/app_text_style.dart';
import '../screen/order_details_screen.dart';

class PaymentSummaryCard extends StatelessWidget {
  final String subTotal;
  final String vat;
  final String shipping;
  final String total;

  const PaymentSummaryCard({
    super.key,
    required this.subTotal,
    required this.vat,
    required this.shipping,
    required this.total,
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
              "Payment Summary",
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

            KeyValueTextRow(
              k: "Subtotal",
              v: subTotal,
            ),

            SizedBox(height: 12.h),

            KeyValueTextRow(
              k: "VAT",
              v: vat,
            ),

            SizedBox(height: 12.h),

            KeyValueTextRow(
              k: "Shipping",
              v: shipping,
            ),

            SizedBox(height: 12.h),

            KeyValueTextRow(
              k: "Total payment amount",
              v: total,
            ),

          ],
        ),
      ),
    );
  }
}
