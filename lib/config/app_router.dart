import 'package:flutter/material.dart';
import '../view/chat_dashboard_view.dart';
import '../view/chat_screen.dart';
import '../view/login_view.dart';
import '../view/otp_view.dart';
import '../view/splash_view.dart';


class AppRouter {
  static const splash = '/';
  static const login = '/login';
  static const otp = '/otp';
  static const chat = '/chat';
  static const chatDetail = '/chatDetail';

  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case otp:
        final args = settings.arguments as Map<String, dynamic>?;
        final phone = args?['phone'] as String? ?? '';
        return MaterialPageRoute(builder: (_) => OtpView(phone: phone));
      case chat:
        return MaterialPageRoute(builder: (_) => const ChatDashboardView());
      case chatDetail:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(chatId: args['id'], name: args['name']),
        );
      default:
        return MaterialPageRoute(builder: (_) => const SplashView());
    }
  }
}
