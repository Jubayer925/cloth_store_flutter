import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';


class RecentAddedItems extends StatelessWidget {
  const RecentAddedItems({
    super.key,
    required this.items,
  });

  final List<Map<String, String>> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 115.h,
      child: ListView.builder(
        padding: EdgeInsets.only(left: 20),
        itemCount: items.length + 1,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {

          if(index == 0) {
            return Container(
              height: 112.h,
              width: 112.w,
              margin: EdgeInsets.only(right: 12.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(56),
                color: const Color(0xfff9fafb),
              ),
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                    dashPattern: [3, 4],
                    strokeWidth: 0.7,
                    radius: Radius.circular(56),
                    color: Color(0xffdfe3e8)
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppImages.plusSvg,
                    height: 24.h,
                    width: 24.w,
                  ),
                ),
              ),
            ); }

          final item = items[index - 1];
          return Container(
            height: 112.h,
            width: 112.w,
            margin: EdgeInsets.only(right: 12.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.transparent,
              border: Border.all(width: 1, color: const Color(0xfff1f1f1)),
            ),
            child: Center(
              child: Image.asset(item["image"]!, height: 95.h, width: 84.w,),
            ),
          );
        },
      ),
    );
  }
}

