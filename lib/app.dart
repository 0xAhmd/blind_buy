import 'package:flutter/material.dart';

import 'core/core.dart';
import 'features/auth/forgot_password_screen.dart';
import 'features/auth/new_password_screen.dart';
import 'features/auth/otp_screen.dart';
import 'features/auth/password_updated_screen.dart';
import 'features/auth/sign_in_screen.dart';
import 'features/auth/sign_up_screen.dart';
import 'features/cart/cart_screen.dart';
import 'features/checkout/checkout_address_screen.dart';
import 'features/checkout/checkout_payment_screen.dart';
import 'features/checkout/checkout_review_screen.dart';
import 'features/checkout/order_confirmed_screen.dart';
import 'features/home/mood_screen.dart';
import 'features/learn/article_screen.dart';
import 'features/learn/learn_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/orders/map_screen.dart';
import 'features/orders/orders_screen.dart';
import 'features/orders/track_order_screen.dart';
import 'features/product/brand_screen.dart';
import 'features/product/product_screen.dart';
import 'features/settings/change_password_screen.dart';
import 'features/settings/delete_account_screen.dart';
import 'features/settings/edit_profile_screen.dart';
import 'features/settings/help_screen.dart';
import 'features/settings/privacy_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/settings/terms_screen.dart';
import 'features/shell/main_shell.dart';
import 'features/shop/shop_screen.dart';
import 'features/wallet/address_form_screen.dart';
import 'features/wallet/addresses_screen.dart';
import 'features/wallet/card_form_screen.dart';
import 'features/wallet/cards_screen.dart';
import 'features/wishlist/wishlist_screen.dart';

class BlindBuyApp extends StatelessWidget {
  const BlindBuyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Rebuilds the whole app when the user switches dark / light mode.
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) => MaterialApp(
        title: 'Blind Buy',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(Brightness.light),
        darkTheme: buildAppTheme(Brightness.dark),
        themeMode: themeController.isDark ? ThemeMode.dark : ThemeMode.light,
        initialRoute: Routes.splash,
        routes: {
          Routes.splash: (_) => const SplashScreen(),
          Routes.onboarding: (_) => const OnboardingScreen(),
          Routes.signIn: (_) => const SignInScreen(),
          Routes.signUp: (_) => const SignUpScreen(),
          Routes.forgotPassword: (_) => const ForgotPasswordScreen(),
          Routes.otp: (_) => const OtpScreen(),
          Routes.newPassword: (_) => const NewPasswordScreen(),
          Routes.passwordUpdated: (_) => const PasswordUpdatedScreen(),
          Routes.main: (_) => const MainShell(),
          Routes.product: (context) => ProductScreen(product: _productArg(context)),
          Routes.brand: (_) => const BrandScreen(),
          Routes.shop: (_) => const ShopScreen(),
          Routes.wishlist: (_) => const WishlistScreen(),
          Routes.cart: (_) => const CartScreen(),
          Routes.orders: (_) => const OrdersScreen(),
          Routes.trackOrder: (_) => const TrackOrderScreen(),
          Routes.checkoutAddress: (_) => const CheckoutAddressScreen(),
          Routes.checkoutPayment: (_) => const CheckoutPaymentScreen(),
          Routes.checkoutReview: (_) => const CheckoutReviewScreen(),
          Routes.orderConfirmed: (_) => const OrderConfirmedScreen(),
          Routes.notifications: (_) => const NotificationsScreen(),
          Routes.settings: (_) => const SettingsScreen(),
          Routes.learn: (_) => const LearnScreen(),
          Routes.addresses: (_) => const AddressesScreen(),
          Routes.addressForm: (_) => const AddressFormScreen(),
          Routes.cards: (_) => const CardsScreen(),
          Routes.cardForm: (_) => const CardFormScreen(),
          Routes.editProfile: (_) => const EditProfileScreen(),
          Routes.changePassword: (_) => const ChangePasswordScreen(),
          Routes.deleteAccount: (_) => const DeleteAccountScreen(),
          Routes.privacy: (_) => const PrivacyScreen(),
          Routes.terms: (_) => const TermsScreen(),
          Routes.help: (_) => const HelpScreen(),
          Routes.article: (_) => const ArticleScreen(),
          Routes.mood: (_) => const MoodScreen(),
          Routes.map: (_) => const MapScreen(),
        },
      ),
    );
  }
}

/// The product passed with `Navigator.pushNamed(..., arguments: product)`.
Product _productArg(BuildContext context) =>
    ModalRoute.of(context)?.settings.arguments as Product? ?? oudWood;
