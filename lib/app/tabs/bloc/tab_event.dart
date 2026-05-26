import 'package:test/app/navigation/app_routes.dart';

abstract class TabEvent {}

class TabSelected extends TabEvent {
  final AppTab tab;

  TabSelected(this.tab);
}
