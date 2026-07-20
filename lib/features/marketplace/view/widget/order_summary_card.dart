import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import '../../../../util/text_style/app_text_style.dart';



class OrderSummaryCard extends StatelessWidget {

  final String subTotal;
  final String shipping;
  final String tax;
  final String total;


  const OrderSummaryCard({
    super.key, required this.subTotal, required this.shipping, required this.tax, required this.total,

  });


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
              color: AppColors.borderColor, width: 1.h)
      ),
      child: Padding(padding: EdgeInsets.all(16), child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Summary",
            style: AppTextStyle.style(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textColor),
          ),
          SizedBox(height: 24.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Subtotal",
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff454F5B)),
              ),
              Text(
                subTotal,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor),
              ),

            ],
          ),
          SizedBox(height: 12.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Shipping Fee",
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff454F5B)),
              ),
              Text(
                shipping,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor),
              ),

            ],
          ),
          SizedBox(height: 12.h,),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Tax",
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff454F5B)),
              ),
              Text(
                tax,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor),
              ),

            ],
          ),
          SizedBox(height: 12.h,),
          Container(height: 1.h, width: double.infinity, color: Color(0xffDFE3E8),),
          SizedBox(height: 12.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Amount",
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor),
              ),
              Text(
                total,
                style: AppTextStyle.style(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor),
              ),

            ],
          ),
        ],
      )),
    );
  }
}
