import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:juanortega_flutter/features/auth/signIn/controller/login_controller.dart';
import 'package:juanortega_flutter/features/auth/signIn/controller/new_pass_controller.dart';
import 'package:juanortega_flutter/features/auth/signIn/controller/otp_verification_controller.dart';
import 'package:juanortega_flutter/features/auth/signUp/controller/email_verification_controller.dart';
import 'package:juanortega_flutter/features/auth/signUp/controller/setup_pass_controller.dart';
import 'package:juanortega_flutter/features/auth/signUp/controller/signup_controller.dart';
import 'package:juanortega_flutter/features/bottom_nav/controller/bottom_nav_controller.dart';
import 'package:juanortega_flutter/features/build_closet/controller/build_closet_controller.dart';
import 'package:juanortega_flutter/features/build_closet/controller/tag_clothing_controller.dart';
import 'package:juanortega_flutter/features/closet/controller/closet_controller.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/manual_outfit_controller.dart';
import 'package:juanortega_flutter/features/manual_outfit/manual_outfit_create/controller/new_outfit_controler.dart';
import 'package:juanortega_flutter/features/outfit/controller/outfit_controller.dart';
import 'package:juanortega_flutter/features/profile/controller/change_password_controller.dart';
import 'package:juanortega_flutter/features/profile/controller/notification_controller.dart';
import 'package:juanortega_flutter/features/profile/controller/order_controller.dart';
import 'package:juanortega_flutter/features/profile/screen/edit_profile_screen.dart';
import 'package:juanortega_flutter/features/splash/controller/splash_controller.dart';
import 'package:juanortega_flutter/features/subscription/controller/subscription_controller.dart';
import 'package:juanortega_flutter/util/app_constants/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/remote/dio/dio_client.dart';
import 'core/network/remote/dio/logging_interceptor.dart';
import 'features/ai_outfit/controller/ai_outfit_builder_controller/ai_outfit_builder_controller.dart';
import 'features/marketplace/controller/marketplace_controller.dart';


final sl = GetIt.instance;

Future<void> init() async {

  /// Core
  sl.registerLazySingleton(() => DioClient(AppConstants.baseUrl, sl(), loggingInterceptor: sl(), sharedPreferences: sl()));

  /// Repository
  // sl.registerLazySingleton(() => AuthRepo(dioClient: sl()));
  // sl.registerLazySingleton(() => OtpVerificationRepo(dioClient: sl()));
  // sl.registerLazySingleton(() => ForgotPasswordRepo(dioClient: sl()));
  // sl.registerLazySingleton(() => ForgotOtpVerificationRepo(dioClient: sl()));
  // sl.registerLazySingleton(() => ResetPasswordRepo(dioClient: sl()));
  // sl.registerLazySingleton(() => JournalRepo(dioClient: sl()));
  // sl.registerLazySingleton(() => MeditateRepo(dioClient: sl()));

  /// Controller
  Get.lazyPut(() => SplashController(),fenix: true);
  Get.lazyPut(() => SignUpaController(),fenix: true);
  Get.lazyPut(() => EmailVerificationController(),fenix: true);
  Get.lazyPut(() => SetupPassController(),fenix: true);
  Get.lazyPut(() => LogInController(),fenix: true);
  Get.lazyPut(() => NewPassController(),fenix: true);
  Get.lazyPut(() => OtpVerificationController(),fenix: true);
  Get.lazyPut(() => BuildClosetController(),fenix: true);
  Get.lazyPut(() => TagClothingController(),fenix: true);
  Get.lazyPut(() => BottomNavController(),fenix: true);
  Get.lazyPut(() => ChangePassController(),fenix: true);
  Get.lazyPut(() => ClosetController(),fenix: true);
  Get.lazyPut(() => NotificationController(),fenix: true);
  Get.lazyPut(() => EditProfileScreen(),fenix: true);
  Get.lazyPut(() => OutfitController(),fenix: true);
  Get.lazyPut(() => ManualOutfitController(),fenix: true);
  Get.lazyPut(() => NewOutfitController(),fenix: true);
  Get.lazyPut(() => MarketplaceController(),fenix: true);
  Get.lazyPut(() => SubscriptionController(),fenix: true);
  Get.lazyPut(() => OrderController(),fenix: true);


  ///Ai outfit controller
  Get.lazyPut(() => AiOutfitBuilderController(),fenix: true);



  /// External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => LoggingInterceptor());


}