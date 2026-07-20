

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/ai_outfit/presentation/widgetss/custom_app_bar/custom_appbar.dart';
import 'package:juanortega_flutter/util/app_colors/app_colors.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';
import 'package:juanortega_flutter/util/text_style/app_text_style.dart';
import '../../controller/ai_outfit_builder_controller/ai_outfit_builder_controller.dart';
import '../widgetss/ai_chat_textfiled_widget/ai_chat_text_filed.dart';
import '../widgetss/custom_container_widget/ai_chat_container_widget.dart';
import '../widgetss/custom_container_widget/user_chat_container_widget.dart';

class AiOutfitBuilderScreen extends StatelessWidget   {
  static const String routeName = '/aioutfitSceen';
  AiOutfitBuilderScreen({super.key});

  final sendMessageController = TextEditingController();
  final aiOutfitController = Get.find<AiOutfitBuilderController >();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: CustomAppbar(),

      body: Column(
        children: [

          Expanded(
            child: Obx(() {
              final messages = aiOutfitController.messages;

              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 0.h),
                physics: const BouncingScrollPhysics(),
                itemCount: messages.length + 1, // +1 for the fixed greeting
                itemBuilder: (context, index) {
                  if (index == 0) {
                    // Always show AI greeting at index 0
                    return AiChatContainerWidget(
                      text:
                      "Hi there! I’m your AI stylist 🤖👗 Here to help you create amazing outfits. How would you like to start today?",
                    );
                  }

                  // Offset index by 1 because greeting occupies index 0
                  final msg = messages[index - 1];
                  final isUser = msg['isUser'] ?? false;
                  final contentWidget = msg['contentWidget'] as Widget?;

                  if (contentWidget != null) {
                    // If contentWidget exists, show it (with optional text above)
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if ((msg['text'] ?? "").isNotEmpty)
                          isUser
                              ? UserChatContainer(userText: msg['text'])
                              : AiChatContainerWidget(text: msg['text']),
                        SizedBox(height: 8.h),
                        contentWidget,
                      ],
                    );
                  }

                  // Otherwise, just show normal message
                  return isUser
                      ? UserChatContainer(userText: msg['text'])
                      : AiChatContainerWidget(text: msg['text']);
                },
              );
            }),
          ),

         Divider(),
         Padding(
           padding:  EdgeInsets.only(left: 18.w),
           child: SizedBox(
              height: 43.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: aiOutfitController.occasionList.length,
                separatorBuilder: (context, index) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  final occasion = aiOutfitController.occasionList[index];
                  return OccasionItemWidget(occasion: occasion,
                    onTap: () {
                    aiOutfitController.onOccasionSelected(occasion);
                    },);
                },
              ),
            ),
         ),
         SendMessageWidget(
            sendMessageController: sendMessageController,
            onTap: () {
              final text = sendMessageController.text.trim();
              if (text.isNotEmpty) {
                aiOutfitController.sendMessage(text, isUser: true);
                sendMessageController.clear();
              }
            },
          ),
         SizedBox(height: 20.h,),

        ],
      ) ,


    );
  }
}



class OccasionItemWidget extends StatelessWidget {
  const OccasionItemWidget({
    super.key,
    required this.occasion,
    required this.onTap
  });

  final String occasion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Center(
          child: Text(
            occasion,
            style: AppTextStyle.body14(
              fontWeight: FontWeight.w500,
            ).copyWith(fontSize: 12.sp),
          ),
        ),
      ),
    );
  }
}

class SendMessageWidget extends StatelessWidget {
  const SendMessageWidget({
    super.key,
    required this.sendMessageController, required this.onTap
  });

  final TextEditingController sendMessageController;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
              flex: 5,
              child: AiChatCustomTextFormField(
                  hintText: 'Make an Outfit for ..',
                   controller: sendMessageController,
              )),
          SizedBox(width: 8.w,),
          Expanded(
            flex: 1,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(12.r)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SvgPicture.asset(AppImages.sendIcon),
                ),
              ),
            ),

          )
        ],
      ),
    );
  }
}







