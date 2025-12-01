import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../color/app_colors.dart';
import '../gen/assets.gen.dart';

class CustomSearchWidget extends StatelessWidget {
  const CustomSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      elevation: WidgetStatePropertyAll(0),
      backgroundColor: WidgetStatePropertyAll(AppColors.lightGrey),
      leading: Padding(
        padding: const EdgeInsets.only(left: 15),
        child: SvgPicture.asset(Assets.icons.search),
      ),
      hintText: 'Search Store',
      hintStyle: WidgetStatePropertyAll(
        GoogleFonts.poppins(
          color: AppColors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
