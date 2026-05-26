import 'package:flutter_bloc/flutter_bloc.dart';
import 'app_routes.dart';
import 'navigation_state.dart';

class NavigationCubit extends Cubit<NavigationState> {
  NavigationCubit() : super(const NavigationState(route: AppRoute.firstTab));

  void goTo(AppRoute route, {Map<String, dynamic>? params}) {
    emit(NavigationState(route: route, params: params ?? {}));
  }
}
