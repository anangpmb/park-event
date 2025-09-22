import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/ui/feature/event/list/event_screen.dart';
import 'package:park_navigate/ui/feature/home/component/bottom_navigation_home.dart';
import 'package:park_navigate/ui/feature/home/home_state.dart';
import 'package:park_navigate/ui/feature/map/map_screen.dart';
import 'package:park_navigate/ui/feature/map/map_view_model.dart';
import 'package:park_navigate/ui/feature/profile/menu/profile_menu_screen.dart';

import '../../../config/core/base_state.dart';
import '../../../routing/session_cubit.dart';
import 'home_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      EventScreen(),
      BlocProvider<MapViewModel>(
        lazy: true,
        create: (context) => MapViewModel(),
        child: MapScreen(),
      ),
      ProfileMenuScreen(),
    ];

    final viewModel = context.read<HomeViewModel>();

    return BlocBuilder<HomeViewModel, BaseState>(
      builder: (context, state) {
        if (state is BaseSuccess) {
          final successState = state as BaseSuccess<HomeState>;
          return Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                _screens[state.data.currentNavigationIndex],
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 16,
                  child: BottomNavigationHome(
                    currentIndex: successState.data.currentNavigationIndex,
                    onTap: (index) {
                      viewModel.setCurrentNavigationItem(index);
                    },
                  ),
                ),
              ],
            ),
          );
        }
        return Container();
      },
    );
  }
}
