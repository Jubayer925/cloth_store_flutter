import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:juanortega_flutter/features/auth/auth_option_screen.dart';
import 'package:juanortega_flutter/features/onboarding/widget/splash1_title.dart';
import 'package:juanortega_flutter/features/onboarding/widget/splash2_title.dart';
import 'package:juanortega_flutter/util/app_images/app_images.dart';

import '../widget/splash3_title.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();

  final RxInt currentPage = 0.obs;

  final dynamic titles = [
    Splash1Title(),
    Splash2Title(),
    Splash3Title(),
  ];

  final List<String> subTitles = [
    'Upload outfits, organize your wardrobe,\nand keep every style in one place.',
    'AI suggests perfect looks for your vibe,\noccasion, and weather needs.',
    'Mix styles, save favorites, and enjoy fresh\noutfit ideas effortlessly.',
  ];

  final List<String> images = [
    AppImages.splash1,
    AppImages.splash2,
    AppImages.splash3,
  ];

  String get buttonTitle => isLastPage ? "Get Started" : "Continue";

  bool get isLastPage => currentPage.value == 2;

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void onContinueTap() {
    if (isLastPage) {
      Get.toNamed(AuthOptionScreen.routeName);
      debugPrint("Navigate to Next Screen!");
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void onSkipTap() {
    Get.toNamed(AuthOptionScreen.routeName);
    debugPrint("Skip Onboarding!");
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}