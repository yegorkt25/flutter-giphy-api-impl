import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/first_tab/first_tab_page.dart';
import '../../../features/second_tab/second_tab_page.dart';
import '../../navigation/app_routes.dart';
import '../bloc/tab_event.dart';
import '../bloc/tab_bloc.dart';
import '../bloc/tab_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabBloc, TabState>(
      builder: (context, state) {
        return Scaffold(
          body: IndexedStack(
            index: state.currentIndex,
            children: const [FirstTabPage(), SecondTabPage()],
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: state.currentIndex,
            onTap: (index) {
              final bloc = context.read<TabBloc>();

              if (index == 0) {
                bloc.add(TabSelected(AppTab.first));
              } else {
                bloc.add(TabSelected(AppTab.second));
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'First'),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Second',
              ),
            ],
          ),
        );
      },
    );
  }
}
