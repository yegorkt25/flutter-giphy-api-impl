import 'package:flutter_bloc/flutter_bloc.dart';
import '../../navigation/app_coordinator.dart';

import 'tab_event.dart';
import 'tab_state.dart';

class TabBloc extends Bloc<TabEvent, TabState> {
  final AppCoordinator coordinator;

  TabBloc(this.coordinator) : super(TabState.initial()) {
    on<TabSelected>((event, emit) {
      emit(state.copyWith(currentTab: event.tab));

      coordinator.openTab(event.tab);
    });
  }
}
