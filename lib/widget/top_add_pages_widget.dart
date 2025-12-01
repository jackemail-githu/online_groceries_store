import 'package:flutter/material.dart';
import '../color/app_colors.dart';

class TopAddPagesWidget extends StatelessWidget {
  const TopAddPagesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            color: index == 0 ? AppColors.lightGrey : AppColors.black,
            borderRadius: BorderRadius.circular(5),
          ),
        );
      },
    );
  }
}
