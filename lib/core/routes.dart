/// All named routes. The route table itself lives in `app.dart`.
class Routes {
  Routes._();

  // Onboarding + auth
  static const splash = '/';
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const forgotPassword = '/forgot-password';
  static const otp = '/otp';
  static const newPassword = '/new-password';
  static const passwordUpdated = '/password-updated';

  // Main app
  static const main = '/main';
  static const product = '/product'; // argument: Product
  static const brand = '/brand';
  static const shop = '/shop';
  static const cart = '/cart';
  static const checkoutAddress = '/checkout/address';
  static const checkoutPayment = '/checkout/payment';
  static const checkoutReview = '/checkout/review';
  static const orderConfirmed = '/checkout/done';
  static const orders = '/orders';
  static const trackOrder = '/track-order';
  static const notifications = '/notifications';
  static const wishlist = '/wishlist';
  static const settings = '/settings';
  static const learn = '/learn';
  static const addresses = '/addresses';
  static const addressForm = '/addresses/form'; // optional argument: Address to edit
  static const cards = '/cards';
  static const cardForm = '/cards/form';
  static const editProfile = '/profile/edit';
  static const changePassword = '/settings/password';
  static const deleteAccount = '/settings/delete-account';
  static const privacy = '/settings/privacy';
  static const terms = '/settings/terms';
  static const help = '/settings/help';
  static const article = '/learn/article'; // argument: Article
  static const mood = '/mood'; // argument: mood name (String)
  static const map = '/map'; // argument: Order
}
