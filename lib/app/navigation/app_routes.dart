enum AppRoute { firstTab, secondTab }

int indexFromRoute(AppRoute route) {
  switch (route) {
    case AppRoute.firstTab:
      return 0;
    case AppRoute.secondTab:
      return 1;
  }
}

AppRoute routeFromIndex(int index) {
  switch (index) {
    case 0:
      return AppRoute.firstTab;
    case 1:
      return AppRoute.secondTab;
    default:
      return AppRoute.firstTab;
  }
}
