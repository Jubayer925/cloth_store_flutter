import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:juanortega_flutter/features/ai_outfit/presentation/screens/ai_outfit_builder_screen.dart';
import 'package:juanortega_flutter/features/auth/auth_option_screen.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/forgot_pass_screen.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/log_in_screen.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/new_password_screen.dart';
import 'package:juanortega_flutter/features/auth/signIn/screen/otp_verification_screen.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/email_verification_screen.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/setup_password_screen.dart';
import 'package:juanortega_flutter/features/auth/signUp/screen/sign_up_screen.dart';
import 'package:juanortega_flutter/features/bottom_nav/screen/bottom_nav_bar.dart';
import 'package:juanortega_flutter/features/build_closet/screen/add_cloth_option_screen.dart';
import 'package:juanortega_flutter/features/build_closet/screen/edit_image_screen.dart';
import 'package:juanortega_flutter/features/build_closet/screen/tag_clothing_item_screen.dart';
import 'package:juanortega_flutter/features/build_closet/screen/upload_photo_option_screen.dart';
import 'package:juanortega_flutter/features/build_closet/screen/view_bg_removed_image.dart';
import 'package:juanortega_flutter/features/home/screen/home_screen.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/screen/manual_outfit_create_screen.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/screen/new_outfit_final_screen.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/screen/new_outfit_screen.dart';
import 'package:juanortega_flutter/features/marketplace/view/screen/checkout_screen.dart';
import 'package:juanortega_flutter/features/marketplace/view/screen/marketplace_screen.dart';
import 'package:juanortega_flutter/features/marketplace/view/screen/product_details_screen.dart';
import 'package:juanortega_flutter/features/notification/screen/notification_screen.dart';
import 'package:juanortega_flutter/features/onboarding/screen/onboarding_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/chanage_password_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/delete_account_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/edit_profile_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/favourite_item_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/notification_settings_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/order_details_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/order_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/privacy_screen.dart';
import 'package:juanortega_flutter/features/profile/screen/trms_screen.dart';
import 'package:juanortega_flutter/features/splash/screens/splash_screen.dart';
import 'package:juanortega_flutter/features/subscription/screen/subscription_screen.dart';






class AppRoutes {
  static int duration = 300;

  static final appRoutes = [

    // defaultTransitionPage(name: SplashScreen.routeName, page: () => SplashScreen()),
    // defaultTransitionPage(name: LandingScreen.routeName, page: () => LandingScreen()),
    // defaultTransitionPage(name: OnboardingScreens.routeName, page: () => OnboardingScreens()),
    // defaultTransitionPage(name: SelectRoleScreen.routeName, page: () => SelectRoleScreen()),

    /// Auth screen
    defaultTransitionPage(name: SplashScreen.routeName, page: () => SplashScreen()),
    defaultTransitionPage(name: OnboardingScreen.routeName, page: () => OnboardingScreen()),
    defaultTransitionPage(name: AuthOptionScreen.routeName, page: () => AuthOptionScreen()),
    defaultTransitionPage(name: SignUpScreen.routeName, page: () => SignUpScreen()),
    defaultTransitionPage(name: EmailVerificationScreen.routeName, page: () => EmailVerificationScreen()),
    defaultTransitionPage(name: SetupPasswordScreen.routeName, page: () => SetupPasswordScreen()),
    defaultTransitionPage(name: SignInScreen.routeName, page: () => SignInScreen()),
    defaultTransitionPage(name: ForgotPassScreen.routeName, page: () => ForgotPassScreen()),
    defaultTransitionPage(name: OtpVerificationScreen.routeName, page: () => OtpVerificationScreen()),
    defaultTransitionPage(name: NewPasswordScreen.routeName, page: () => NewPasswordScreen()),
    defaultTransitionPage(name: AddClothOptionScreen.routeName, page: () => AddClothOptionScreen()),
    defaultTransitionPage(name: UploadPhotoOptionScreen.routeName, page: () => UploadPhotoOptionScreen()),
    defaultTransitionPage(name: ViewBgRemovedImage.routeName, page: () => ViewBgRemovedImage()),
    defaultTransitionPage(name: EditImageScreen.routeName, page: () => EditImageScreen()),
    defaultTransitionPage(name: TagClothingScreen.routeName, page: () => TagClothingScreen()),
    defaultTransitionPage(name: BottomNav.routeName, page: () => BottomNav()),
    defaultTransitionPage(name: HomeScreen.routeName, page: () => HomeScreen()),
    defaultTransitionPage(name: DeleteAccountScreen.routeName, page: () => DeleteAccountScreen()),
    defaultTransitionPage(name: ChangePasswordScreen.routeName, page: () => ChangePasswordScreen()),
    defaultTransitionPage(name: NotificationSettingsScreen.routeName, page: () => NotificationSettingsScreen()),
    defaultTransitionPage(name: EditProfileScreen.routeName, page: () => EditProfileScreen()),
    defaultTransitionPage(name: PrivacyScreen.routeName, page: () => PrivacyScreen()),
    defaultTransitionPage(name: TermsScreen.routeName, page: () => TermsScreen()),
    defaultTransitionPage(name: NotificationScreen.routeName, page: () => NotificationScreen()),
    defaultTransitionPage(name: ManualOutfitCreateScreen.routeName, page: () => ManualOutfitCreateScreen()),
    defaultTransitionPage(name: NewOutfitScreen.routeName, page: () => NewOutfitScreen()),
    defaultTransitionPage(name: NewOutfitFinalScreen.routeName, page: () => NewOutfitFinalScreen()),
    defaultTransitionPage(name: MarketplaceScreen.routeName, page: () => MarketplaceScreen()),
    defaultTransitionPage(name: ProductDetailsScreen.routeName, page: () => ProductDetailsScreen()),
    defaultTransitionPage(name: CheckoutScreen.routeName, page: () => CheckoutScreen()),
    defaultTransitionPage(name: SubscriptionScreen.routeName, page: () => SubscriptionScreen()),
    defaultTransitionPage(name: FavouriteItemScreen.routeName, page: () => FavouriteItemScreen()),
    defaultTransitionPage(name: OrderScreen.routeName, page: () => OrderScreen()),
    defaultTransitionPage(name: OrderDetailsScreen.routeName, page: () => OrderDetailsScreen()),



    //====================== Ai outfit==========================================
    defaultTransitionPage(name: AiOutfitBuilderScreen.routeName, page: () => AiOutfitBuilderScreen()),




  ];
}




//
GetPage defaultTransitionPage({
  required String name,
  required GetPageBuilder page,
}) {
  return GetPage(
    name: name,
    page: page,
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}

// for argument pass route
GetPage dynamicArgumentPage({
  required String name,
  required Widget Function(dynamic args) pageBuilder,
}) {
  return GetPage(
    name: name,
    page: () => pageBuilder(Get.arguments),
    transition: Transition.noTransition,
    transitionDuration: Duration(milliseconds: AppRoutes.duration),
  );
}
