import 'package:flutter/material.dart';
import '../../features/onboarding/presentation/pages/welcome_page.dart';
import '../../features/onboarding/presentation/pages/legal_page.dart';
import '../../features/auth/presentation/pages/sign_in_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/auth/presentation/pages/otp_page.dart';
import '../../features/auth/presentation/pages/name_page.dart';
import '../../features/notifications/presentation/pages/allow_notifications_page.dart';
import '../../features/notifications/presentation/pages/success_page.dart';

class AppRouter {
  static const welcome = '/';
  static const legal = '/legal';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const otp = '/otp';
  static const name = '/name';
  static const allowNotifications = '/allow-notifications';
  static const success = '/success';

  static final routes = <String, WidgetBuilder>{
    welcome: (_) => const WelcomePage(),
    legal: (_) => const LegalPage(),
    signIn: (_) => const SignInPage(),
    signUp: (_) => const SignUpPage(),
    otp: (_) => const OtpPage(),
    name: (_) => const NamePage(),
    allowNotifications: (_) => const AllowNotificationsPage(),
    success: (_) => const SuccessPage(),
  };
}
