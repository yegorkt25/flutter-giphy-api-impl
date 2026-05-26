import '../../navigation/app_routes.dart';

class TabState {
  final AppTab currentTab;

  int get currentIndex {
    switch (currentTab) {
      case AppTab.first:
        return 0;

      case AppTab.second:
        return 1;
    }
  }

  const TabState({required this.currentTab});

  factory TabState.initial() {
    return const TabState(currentTab: AppTab.first);
  }

  TabState copyWith({AppTab? currentTab}) {
    return TabState(currentTab: currentTab ?? this.currentTab);
  }
}
