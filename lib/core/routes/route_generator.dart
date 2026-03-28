import 'package:flutter/material.dart';

import '../../screens/account_screens/account_screen.dart';
import '../../screens/account_screens/notifications_screen.dart';
import '../../screens/account_screens/settings_screen.dart';
import '../../screens/auth_screens/forget_password_screen.dart';
import '../../screens/auth_screens/login_screen.dart';
import '../../screens/auth_screens/reset_password_screen.dart';
import '../../screens/auth_screens/signup_screen.dart';
import '../../screens/auth_screens/verify_code_screen.dart';
import '../../screens/main_screens/cart_screen.dart';
import '../../screens/main_screens/home_screen.dart';
import '../../screens/main_screens/products_screen.dart';
import '../../screens/main_screens/saved_screen.dart';
import '../../screens/main_screens/search_screen.dart';
import '../../screens/order_screens/checkout_screen.dart';
import '../../screens/order_screens/order_tracking_screen.dart';
import '../../screens/planned_screens/address_book_screen.dart';
import '../../screens/planned_screens/app_language_screen.dart';
import '../../screens/planned_screens/edit_profile_screen.dart';
import '../../screens/planned_screens/notifications_settings_screen.dart';
import '../../screens/planned_screens/onboarding_screen.dart';
import '../../screens/planned_screens/viewed_products_screen.dart';
import 'route_names.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.home:
        return _buildRoute(settings, const HomeScreen());
      case RouteNames.products:
        return _buildRoute(settings, const ProductsScreen());
      case RouteNames.cart:
        return _buildRoute(settings, const CartScreen());
      case RouteNames.search:
        return _buildRoute(settings, const SearchScreen());
      case RouteNames.saved:
        return _buildRoute(settings, const SavedScreen());
      case RouteNames.login:
        return _buildRoute(settings, const LoginScreen());
      case RouteNames.signup:
        return _buildRoute(settings, const SignupScreen());
      case RouteNames.forgetPassword:
        return _buildRoute(settings, const ForgetPasswordScreen());
      case RouteNames.resetPassword:
        return _buildRoute(settings, const ResetPasswordScreen());
      case RouteNames.verifyCode:
        return _buildRoute(settings, const VerifyCodeScreen());
      case RouteNames.account:
        return _buildRoute(settings, const AccountScreen());
      case RouteNames.settings:
        return _buildRoute(settings, const SettingsScreen());
      case RouteNames.notifications:
        return _buildRoute(settings, const NotificationsScreen());
      case RouteNames.checkout:
        return _buildRoute(settings, const CheckoutScreen());
      case RouteNames.orderTracking:
        return _buildRoute(settings, const OrderTrackingScreen());
      case RouteNames.addressBook:
        return _buildRoute(settings, const AddressBookScreen());
      case RouteNames.viewedProducts:
        return _buildRoute(settings, const ViewedProductsScreen());
      case RouteNames.notificationsSettings:
        return _buildRoute(settings, const NotificationsSettingsScreen());
      case RouteNames.appLanguage:
        return _buildRoute(settings, const AppLanguageScreen());
      case RouteNames.onboarding:
        return _buildRoute(settings, const OnboardingScreen());
      case RouteNames.editProfile:
        return _buildRoute(settings, const EditProfileScreen());
      default:
        return _buildRoute(
          settings,
          _UnknownRouteScreen(routeName: settings.name ?? 'unknown'),
        );
    }
  }

  static MaterialPageRoute<dynamic> _buildRoute(
    RouteSettings settings,
    Widget child,
  ) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => child,
      settings: settings,
    );
  }
}

class _UnknownRouteScreen extends StatelessWidget {
  const _UnknownRouteScreen({
    required this.routeName,
  });

  final String routeName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Route Not Found'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'No route defined for $routeName',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
