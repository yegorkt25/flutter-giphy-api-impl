enum AppTab { first, second }

class AppRoutes {
  static const firstTab = '/first';
  static const secondTab = '/second';

  static String fromTab(AppTab tab) {
    switch (tab) {
      case AppTab.first:
        return firstTab;

      case AppTab.second:
        return secondTab;
    }
  }

  static AppTab toTab(String route) {
    switch (route) {
      case firstTab:
        return AppTab.first;

      case secondTab:
        return AppTab.second;

      default:
        return AppTab.first;
    }
  }
}
