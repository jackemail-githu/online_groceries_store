import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../color/app_colors.dart';
import '../gen/assets.gen.dart';

class AddButtonWidget extends StatelessWidget {
  const AddButtonWidget({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        padding: EdgeInsets.all(14.4),
        backgroundColor: AppColors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      icon: SvgPicture.asset(Assets.icons.add),
    );
  }
}
