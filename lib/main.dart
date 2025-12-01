import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_groceries_store/cubit/home_cubit.dart';
import 'package:online_groceries_store/cubit/main_cubit.dart';
import 'package:online_groceries_store/screen/home_screen.dart';
import 'package:online_groceries_store/screen/splash_screen.dart';
import 'package:online_groceries_store/theme/app_theme.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => MainCubit()),
        BlocProvider(create: (context) => HomeCubit()),
      ],
      child: const OnlineGroceriesStore(),
    ),
  );
}

class OnlineGroceriesStore extends StatelessWidget {
  const OnlineGroceriesStore({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Groceries Store',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: SplashScreen(),
    );
  }
}
