import 'app_routes.dart';

class NavigationState {
  final AppRoute route;
  final Map<String, dynamic> params;

  const NavigationState({required this.route, this.params = const {}});
}
