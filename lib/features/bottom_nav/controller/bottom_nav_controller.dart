import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:juanortega_flutter/features/home/screen/home_screen.dart';
import 'package:juanortega_flutter/features/marketplace/view/screen/marketplace_screen.dart';
import 'package:juanortega_flutter/features/outfit/screen/outfit_screen.dart';

import '../../closet/screen/closet_screen.dart';
import '../../profile/screen/profile_screen.dart';

class BottomNavController extends GetxController {
  var selectedIndex = 0.obs;

  final List<Widget> pages = [
    HomeScreen(),
    ClosetScreen(),
    OutfitScreen(),
    MarketplaceScreen(),
    ProfileScreen(),
  ];

  void onTabTap(int index) {
    selectedIndex.value = index;
  }
}
