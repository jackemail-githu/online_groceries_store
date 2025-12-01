import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../color/app_colors.dart';
import '../gen/assets.gen.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      toolbarHeight: 200,
      title: Column(
        children: [
          SvgPicture.asset(Assets.icons.carrotFilled, height: 32),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(Assets.icons.location),
              const SizedBox(width: 5),
              Text(
                "Tashkent, Uzbekistan",
                textAlign: TextAlign.center,
                style: GoogleFonts.roboto(
                  color: AppColors.darkGrey,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          )
        ],
      ),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(90);
}
