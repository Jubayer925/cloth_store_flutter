import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';

import 'custom_button.dart';

class CommonRectangleButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final Color? bgColor;
  const CommonRectangleButton({
    super.key, required this.title, required this.onTap, this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return CustomAuthButton(title: title, onTap: onTap, showIcon: false, height: 52.h, borderRadius: 10, color: bgColor?? AppColors.primaryColor,);
  }
}