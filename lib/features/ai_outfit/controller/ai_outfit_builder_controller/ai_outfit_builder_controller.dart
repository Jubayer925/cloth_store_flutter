


import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../presentation/widgetss/outfit_card_widget/outfit_card_widget.dart';

class AiOutfitBuilderController extends GetxController {
  final RxBool isChattedFirst = false.obs;

  /// Store messages as maps so we know who sent each message
  final RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;

  final RxList<String> occasionList = <String>[
    'Casual Day',
    'Party Day',
    'Work Meeting',
  ].obs;

  final RxMap<String, List<String>> subOccasionMap = <String, List<String>>{
    'Casual Day': [
      'Casual', 'Streetwear', 'Sporty', 'Minimal', 'Trendy', 'Boho', 'Vintage', 'Modern',
    ],
    'Party Day': [
      'Elegant', 'Glamorous', 'Classic', 'Chic', 'Romantic', 'Festival', 'Trendy', 'Edgy',
    ],
    'Work Meeting': [
      'Formal', 'Business Casual', 'Classic', 'Modern', 'Elegant', 'Minimal',
    ],
  }.obs;

  /// Add new message (AI or User)
  void sendMessage(String text, {bool isUser = false, Widget? contentWidget}) {
    messages.add({'text': text, 'isUser': isUser, 'contentWidget': contentWidget});
  }

  /// Handle when user taps an occasion

  void onOccasionSelected(String occasion) {
    // User message
    sendMessage("Make an outfit for $occasion.", isUser: true);

    // AI message with delay and optional outfit widget
    Future.delayed(const Duration(milliseconds: 500), () {
      // AI text message
      sendMessage(
        "Sure! Generating an outfit for $occasion...",
        isUser: false,
      );

      // After another short delay, show the generated outfit
      Future.delayed(const Duration(milliseconds: 500), () {
        sendMessage(
          "",
          isUser: false,
          contentWidget: Center(child: OutfitCardWidget()), // <-- your outfit widget
        );
      });
    });
  }

}
