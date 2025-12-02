import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_with_bloc/UI/gemini/gemini_sreen.dart';
import 'package:navigation_with_bloc/UI/profilEdit/profil.dart';
import 'package:navigation_with_bloc/UI/logic_seeting/setting.dart';
import 'package:navigation_with_bloc/UI/validator_logic/home_screen.dart';
import 'package:navigation_with_bloc/bloc/navigation_bloc.dart';

class MainPageView extends StatelessWidget {
  final List<Widget> pages = [
    const HomeScreen(),
    ProfileCreationScreen(),
    SettingsScreen(),
    const GeminiSreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return pages[state.currentPage];
        },
      ),
      bottomNavigationBar: BlocBuilder<NavigationBloc, NavigationState>(
        builder: (context, state) {
          return BottomNavigationBar(
            currentIndex: state.currentPage,
            onTap: (value) {
              context.read<NavigationBloc>().add(NavigateToPage(value));
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "home",
                backgroundColor: Colors.black,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "person",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: "setting",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.architecture_sharp),
                label: "gemini",
              ),
            ],
          );
        },
      ),
    );
  }
}
