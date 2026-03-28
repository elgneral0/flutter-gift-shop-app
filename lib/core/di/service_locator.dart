import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../cubits/categories/box_cubit.dart';
import '../../cubits/categories/category_products_cubit.dart';
import '../../cubits/categories/childrin_cubit.dart';
import '../../cubits/categories/cups_cubit.dart';
import '../../cubits/categories/drow_cubit.dart';
import '../../cubits/categories/hoop_cubit.dart';
import '../../cubits/categories/men_cubit.dart';
import '../../cubits/categories/napkins_cubit.dart';
import '../../cubits/categories/photo_frame_cubit.dart';
import '../../cubits/categories/woman_cubit.dart';
import '../../cubits/general/account_cubit.dart';
import '../../cubits/general/account_details_cubit.dart';
import '../../cubits/general/account_screen_cubit.dart';
import '../../cubits/general/bottom_cubit.dart';
import '../../cubits/general/cart_cubit.dart';
import '../../cubits/general/categories_cubit.dart';
import '../../cubits/general/change_password_cubit.dart';
import '../../cubits/general/login_cubit.dart';
import '../../cubits/general/product_cubit.dart';
import '../../cubits/general/saved_cubit.dart';
import '../../cubits/general/signup_cubit.dart';
import '../../cubits/services/category_section_cubit.dart';
import '../../cubits/services/checkout_cubit.dart';
import '../../cubits/services/featured_cubit.dart';
import '../../cubits/services/forget_password_cubit.dart';
import '../../cubits/services/notification_cubit.dart';
import '../../cubits/services/order_tracking_cubit.dart';
import '../../cubits/services/reset_password_cubit.dart';
import '../../cubits/services/search_cubit.dart';
import '../../cubits/services/slider_cubit.dart';
import '../../cubits/services/verify_code_cubit.dart';
import '../../storage/app_preferences_service.dart';
import '../../storage/local_cache_service.dart';
import '../api/api_service.dart';
import '../api/dio_helper.dart';
import '../api/end_points.dart';

final GetIt sl = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    await _registerCoreServices();
    _registerCubitFactories();
  }

  static Future<void> _registerCoreServices() async {
    if (!sl.isRegistered<SharedPreferences>()) {
      final SharedPreferences preferences =
          await SharedPreferences.getInstance();
      sl.registerLazySingleton<SharedPreferences>(() => preferences);
    }

    if (!sl.isRegistered<Dio>()) {
      sl.registerLazySingleton<Dio>(
        () => Dio(
          BaseOptions(
            baseUrl: EndPoints.baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            headers: <String, dynamic>{
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        ),
      );
    }

    if (!sl.isRegistered<DioHelper>()) {
      sl.registerLazySingleton<DioHelper>(() => DioHelper(sl<Dio>()));
    }

    if (!sl.isRegistered<ApiService>()) {
      sl.registerLazySingleton<ApiService>(() => ApiService(sl<DioHelper>()));
    }

    if (!sl.isRegistered<AppPreferencesService>()) {
      sl.registerLazySingleton<AppPreferencesService>(
        () => AppPreferencesService(sl<SharedPreferences>()),
      );
    }

    if (!sl.isRegistered<LocalCacheService>()) {
      sl.registerLazySingleton<LocalCacheService>(() => LocalCacheService());
    }

    final String? token = sl<AppPreferencesService>().token;
    if (token != null && token.isNotEmpty) {
      sl<DioHelper>().setToken(token);
    }
  }

  static void _registerCubitFactories() {
    _registerFactory<SignupCubit>(SignupCubit.new);
    _registerFactory<LoginCubit>(LoginCubit.new);
    _registerFactory<ChangePasswordCubit>(ChangePasswordCubit.new);
    _registerFactory<ProductCubit>(ProductCubit.new);
    _registerFactory<CartCubit>(CartCubit.new);
    _registerFactory<AccountDetailsCubit>(AccountDetailsCubit.new);
    _registerFactory<SavedCubit>(SavedCubit.new);
    _registerFactory<CategoriesCubit>(CategoriesCubit.new);
    _registerFactory<AccountCubit>(AccountCubit.new);
    _registerFactory<BottomCubit>(BottomCubit.new);
    _registerFactory<AccountScreenCubit>(AccountScreenCubit.new);

    _registerFactory<CupsCubit>(CupsCubit.new);
    _registerFactory<HoopCubit>(HoopCubit.new);
    _registerFactory<DrowCubit>(DrowCubit.new);
    _registerFactory<NapkinsCubit>(NapkinsCubit.new);
    _registerFactory<PhotoFrameCubit>(PhotoFrameCubit.new);
    _registerFactory<ChildrinCubit>(ChildrinCubit.new);
    _registerFactory<MenCubit>(MenCubit.new);
    _registerFactory<WomanCubit>(WomanCubit.new);
    _registerFactory<BoxCubit>(BoxCubit.new);
    _registerFactory<CategoryProductsCubit>(CategoryProductsCubit.new);

    _registerFactory<CheckoutCubit>(CheckoutCubit.new);
    _registerFactory<OrderTrackingCubit>(OrderTrackingCubit.new);
    _registerFactory<SearchCubit>(SearchCubit.new);
    _registerFactory<NotificationCubit>(NotificationCubit.new);
    _registerFactory<ForgetPasswordCubit>(ForgetPasswordCubit.new);
    _registerFactory<ResetPasswordCubit>(ResetPasswordCubit.new);
    _registerFactory<VerifyCodeCubit>(VerifyCodeCubit.new);
    _registerFactory<SliderCubit>(SliderCubit.new);
    _registerFactory<FeaturedCubit>(FeaturedCubit.new);
    _registerFactory<CategorySectionCubit>(CategorySectionCubit.new);
  }

  static void _registerFactory<T extends Object>(FactoryFunc<T> factoryFunc) {
    if (sl.isRegistered<T>()) {
      return;
    }

    sl.registerFactory<T>(factoryFunc);
  }
}
