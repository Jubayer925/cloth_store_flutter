import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/profile/controller/edit_profile_controller.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../../util/app_images/app_images.dart';
import '../../../util/text_style/app_text_style.dart';
import '../widget/edit_profile_app_bar.dart';
import '../widget/text_fields.dart';

class EditProfileScreen extends StatelessWidget {
  static String routeName = "/EditProfileScreen";
   EditProfileScreen({super.key});

  final EditProfileController controller = Get.put(EditProfileController());
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  controller.pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  controller.pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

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
          EditProfileAppBar(),
          SizedBox(
            height: 16.h,
          ),
          Container(width: double.infinity, height: 1.h, color: Color(0xffF2F2F2),),
          SizedBox(
            height: 16.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                  children :[
                    Obx( () => ClipRRect(
                      borderRadius: BorderRadius.circular(60),
                      child: controller.selectedImage.value == null? Image.asset(
                        AppImages.demoPhoto,
                        height: 100.h,
                        width: 100.w,
                      ) : Image.file(
                        File(controller.selectedImage.value!.path),
                        width: 100.w,
                        height: 100.h,
                        fit: BoxFit.cover,
                      ),
                    )),

                    Positioned(
                      right: -0.w,
                      bottom: 10.h,
                      child: GestureDetector(
                        onTap: () {

                        },
                        child: GestureDetector(
                          onTap: () {
                            _showPicker(context);
                          },
                          child: SvgPicture.asset(
                            AppImages.camerPick,
                            height: 30.h, width: 30.h,
                          ),
                        ),
                      ),
                    ),
                  ]
              ),
            ],
          ),
          SizedBox(height: 10.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Change Photo",
                style: AppTextStyle.style(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textColor,
                ),
              ),
            ],
          ),
          SizedBox(height: 32.h,),

          TextFields(nameController: nameController, emailController: emailController, dateController: dateController, controller: controller)

        ],
      )),
    );
  }
}




