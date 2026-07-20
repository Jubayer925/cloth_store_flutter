import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import '../../../../common/widgets/cutstom_text_field2.dart';
import '../../../../util/text_style/app_text_style.dart';
import '../../../auth/signUp/screen/sign_up_screen.dart';



class ShippingInfoCard extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController addressController;
  final TextEditingController cityController;
  final TextEditingController zipController;
  final TextEditingController emailController;


  const ShippingInfoCard({
    super.key, required this.nameController, required this.phoneController, required this.addressController, required this.cityController, required this.zipController, required this.emailController,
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
          Row(
            children: [
              SvgPicture.asset(AppImages.greenMap, height: 20.h, width: 20.w,),
              SizedBox(width: 8.w,),
              Text(
                "Shipping Information",
                style: AppTextStyle.style(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor),
              ),
            ],
          ),

          SizedBox(height: 24.h,),
          FieldTitle(title: "Full Name",),
          SizedBox(height: 8.h,),
          CustomTextField(
            hintText: "Enter your full name",
            controller: nameController,
            height: 52.h,
          ),
          SizedBox(height: 16.h,),
          FieldTitle(title: "Phone Number",),
          SizedBox(height: 8.h,),
          CustomTextField(
            hintText: "Enter your phone number",
            controller: phoneController,
            height: 52.h,
          ),
          SizedBox(height: 16.h,),
          FieldTitle(title: "Email Address",),
          SizedBox(height: 8.h,),
          CustomTextField(
            hintText: "Enter your email address",
            controller: emailController,
            height: 52.h,
          ),
          SizedBox(height: 16.h,),
          FieldTitle(title: "Street Address",),
          SizedBox(height: 8.h,),
          CustomTextField(
            hintText: "Enter your street address",
            controller: addressController,
            height: 52.h,
          ),
          SizedBox(height: 16.h,),
          Row(
            children: [
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FieldTitle(title: "City",),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "Enter your city",
                    controller: cityController,
                    height: 52.h,
                  )
                ],
              ),),
              SizedBox(width: 15.w,),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FieldTitle(title: "ZIP Code",),
                  SizedBox(height: 8.h,),
                  CustomTextField(
                    hintText: "Zip code",
                    controller: zipController,
                    height: 52.h,
                  )
                ],
              ),)
            ],
          )

        ],
      )),
    );
  }
}
