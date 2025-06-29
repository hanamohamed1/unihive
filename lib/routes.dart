import 'package:flutter/material.dart';
import 'package:unihive/features/library/presentation/screens/for%20students/home_library_s_screen.dart';
import 'package:unihive/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:unihive/features/profile/presentation/screens/profile_screen.dart';

class AppRoutes {
  static const String library = '/library';
  static const String chat = '/chat';
  static const String notifications = '/notifications';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case library:
        return MaterialPageRoute(builder: (_) => LibraryScreen());
      case notifications:
        return MaterialPageRoute(builder: (_) => NotificationScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
        );
    }
  }
}
