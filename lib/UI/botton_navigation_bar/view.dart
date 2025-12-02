import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_with_bloc/UI/botton_navigation_bar/main_page_view.dart';
import 'package:navigation_with_bloc/bloc/navigation_bloc.dart';

class ViewPage extends StatelessWidget {
  const ViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NavigationBloc(),
      child: MainPageView(),
    );
  }
}
