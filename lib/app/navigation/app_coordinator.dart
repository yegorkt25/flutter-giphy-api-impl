import 'package:flutter/material.dart';
import 'app_routes.dart';

class AppCoordinator {
  final navigatorKey = GlobalKey<NavigatorState>();

  void openTab(AppTab tab) {
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      AppRoutes.fromTab(tab),
      (route) => false,
    );
  }
}
