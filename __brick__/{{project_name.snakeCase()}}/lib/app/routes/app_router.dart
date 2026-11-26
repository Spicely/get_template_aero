import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:go_router/go_router.dart';

import '../modules/browser/views/browser_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/splash/views/splash_view.dart';

// ignore_for_file: constant_identifier_names

part 'app_routes.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter._();

  static const String initial = Routes.SPLASH;

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: initial,
    observers: [FlutterSmartDialog.observer],
    routes: [
      GoRoute(
        path: _Paths.SPLASH,
        name: Routes.SPLASH,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: _Paths.HOME,
        name: Routes.HOME,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: _Paths.BROWSER,
        name: Routes.BROWSER,
        builder: (context, state) {
          final params = state.uri.queryParameters;
          return BrowserView(
            url: params['url'] ?? '',
            title: params['title'] ?? '',
          );
        },
      ),
    ],
  );
}
