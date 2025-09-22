import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/config/dependencies.dart';
import 'package:park_navigate/routing/router.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); // <—
  runApp(MultiProvider(
      providers: providersRemote,
      child: MultiBlocProvider(providers: blocProvider, child: MyApp())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Tickety',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(
          primary: MyColors.primary,
            brightness: Brightness.light,
            seedColor: MyColors.primary,
            secondary: MyColors.primary_light,
            tertiary: MyColors.accent,
            surface: Colors.white),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              primary: MyColors.primary,
              brightness: Brightness.dark,
              seedColor: MyColors.primary,
              secondary: MyColors.primary_light,
              tertiary: MyColors.accent,
              surface: MyColors.background_dark)),
      routerConfig: router(),
    );
  }
}
