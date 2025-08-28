import 'package:flutter/material.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';
import '../presentation/now_playing_screen/now_playing_screen.dart';
import '../presentation/search_screen/search_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/home_screen/home_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String splash = '/splash-screen';
  static const String settings = '/settings-screen';
  static const String nowPlaying = '/now-playing-screen';
  static const String search = '/search-screen';
  static const String login = '/login-screen';
  static const String home = '/home-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    splash: (context) => const SplashScreen(),
    settings: (context) => const SettingsScreen(),
    nowPlaying: (context) => const NowPlayingScreen(),
    search: (context) => const SearchScreen(),
    login: (context) => const LoginScreen(),
    home: (context) => const HomeScreen(),
    // TODO: Add your other routes here
  };
}
