import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:online_groceries_store/color/app_colors.dart';
import 'package:online_groceries_store/gen/assets.gen.dart';
import 'package:online_groceries_store/screen/home_screen.dart';
import 'package:online_groceries_store/screen/main_screen.dart';
import 'package:online_groceries_store/widget/app_button_widget.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "assets/images/onboarding.png",
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height,
            fit: BoxFit.cover,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(),
              SvgPicture.asset(Assets.icons.carrotWhite),
              Text(
                "Welcome to our store",
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  color: AppColors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Get your groceries in as fast as one hour",
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  color: AppColors.whiteGrey,
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.5, vertical: 40),
                child: AppButtonWidget(
                  text: "Get started",
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => MainScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
