import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/common/button/common_rectangle_button.dart';
import 'package:juanortega_flutter/features/profile/controller/edit_profile_controller.dart';
import '../../../common/widgets/cutstom_text_field2.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../../auth/signUp/screen/sign_up_screen.dart';


class TextFields extends StatelessWidget {
  const TextFields({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.dateController,
    required this.controller,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController dateController;
  final EditProfileController controller;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FieldTitle(title: "Full Name",),
            SizedBox(height: 8.h,),
            CustomTextField(
              fieldColor: Color(0xfff3f4f6),
              hintText: "Enter your full name",
              controller: nameController,
              height: 52.h,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Name is required";
                } else if (value.trim().length < 3) {
                  return "Name must contain at least 3 character";
                }
                return null;
              },
            ),
            SizedBox(height: 16.h,),
            FieldTitle(title: "Email address",),
            SizedBox(height: 8.h,),
            CustomTextField(
              fieldColor: Color(0xfff3f4f6),
              hintText: "Enter your email address",
              controller: emailController,
              height: 52.h,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter an email";
                } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                    .hasMatch(value)) {
                  return "Please enter a valid email";
                }
                return null;
              },
            ),
            SizedBox(height: 16.h,),
            FieldTitle(title: "Date of Birth",),
            SizedBox(height: 8.h,),
            CustomTextField(
              fieldColor: Color(0xfff3f4f6),
              onTap: () async {
                FocusScope.of(context).requestFocus(FocusNode());
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (pickedDate != null) {
                  dateController.text =
                  "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                }
              },
              hintText: "dd/mm/yyyy",
              controller: dateController,
              rightIcon: SvgPicture.asset(AppImages.calendar),
              height: 52.h,
              read: true,
            ),
            SizedBox(height: 16.h,),
            FieldTitle(title: "Gender",),
            SizedBox(height: 8.h,),
            Obx(() => Container(
              height: 52.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color:  Color(0xfff3f4f6),
                border: Border.all(width: 1, color: const Color(0xfff0f0f0)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: controller.selectedGender.value,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    size: 16,
                    color: Color(0xff121212),
                  ),
                  items: [
                    "Male",
                    "Female",
                    "Others",
                  ].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value,
                        style: AppTextStyle.style(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xff121212),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? val) {
                    if (val != null) {
                      controller.updateGender(val);
                    }
                  },
                ),
              ),
            )),
            Spacer(),
            CommonRectangleButton(title: "Save Change", onTap: () {}),
            SizedBox(height: 10.h,),
          ],
        ),
      ),
    );
  }
}