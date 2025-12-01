import 'package:flutter/material.dart';
import 'package:online_groceries_store/color/app_colors.dart';
import 'package:online_groceries_store/gen/assets.gen.dart';
import 'package:online_groceries_store/screen/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 2), () {
      Future.microtask((){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OnBoardingScreen()),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.green,
      body: Center(child: Assets.images.splashLogo.image()),
    );
  }
}
