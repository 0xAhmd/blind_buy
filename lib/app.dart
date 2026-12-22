import 'package:flutter/material.dart';

import 'core/core.dart';
import 'core/widgets/coming_soon_screen.dart';
import 'features/auth/forgot_password_screen.dart';
import 'features/auth/new_password_screen.dart';
import 'features/auth/otp_screen.dart';
import 'features/auth/password_updated_screen.dart';
import 'features/auth/sign_in_screen.dart';
import 'features/auth/sign_up_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/shell/main_shell.dart';

class BlindBuyApp extends StatelessWidget {
  const BlindBuyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blind Buy',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: Routes.splash,
      routes: {
        // Done
        Routes.splash: (_) => const SplashScreen(),
        Routes.onboarding: (_) => const OnboardingScreen(),
        Routes.signIn: (_) => const SignInScreen(),
        Routes.signUp: (_) => const SignUpScreen(),
        Routes.forgotPassword: (_) => const ForgotPasswordScreen(),
        Routes.otp: (_) => const OtpScreen(),
        Routes.newPassword: (_) => const NewPasswordScreen(),
        Routes.passwordUpdated: (_) => const PasswordUpdatedScreen(),
        Routes.main: (_) => const MainShell(),

        // TODO: replace each placeholder with its real screen.
        Routes.product: (_) => const ComingSoonScreen('Product'),
        Routes.brand: (_) => const ComingSoonScreen('Brand'),
        Routes.shop: (_) => const ComingSoonScreen('The Shop'),
        Routes.cart: (_) => const ComingSoonScreen('My Cart'),
        Routes.checkoutAddress: (_) => const ComingSoonScreen('Checkout'),
        Routes.checkoutPayment: (_) => const ComingSoonScreen('Payment'),
        Routes.checkoutReview: (_) => const ComingSoonScreen('Review Order'),
        Routes.orderConfirmed: (_) => const ComingSoonScreen('Order Confirmed'),
        Routes.orders: (_) => const ComingSoonScreen('Orders'),
        Routes.trackOrder: (_) => const ComingSoonScreen('Track Package'),
        Routes.notifications: (_) => const ComingSoonScreen('Notifications'),
        Routes.wishlist: (_) => const ComingSoonScreen('Wishlist'),
        Routes.settings: (_) => const ComingSoonScreen('Settings'),
        Routes.learn: (_) => const ComingSoonScreen('The Nose'),
      },
    );
  }
}
