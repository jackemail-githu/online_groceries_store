import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_groceries_store/color/app_colors.dart';
import 'package:online_groceries_store/cubit/main_cubit.dart';
import 'package:online_groceries_store/gen/assets.gen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: context.watch<MainCubit>().screens[context.watch<MainCubit>().currentIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          topLeft: Radius.circular(16),
        ),
        child: BottomNavigationBar(
          elevation: 10,
          currentIndex: context.watch<MainCubit>().currentIndex,
          onTap: (value) {
            context.read<MainCubit>().changeIndex(value);
          },
          backgroundColor: AppColors.white,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                Assets.icons.shop,
                colorFilter: ColorFilter.mode(AppColors.black, BlendMode.srcIn),
              ),
              label: "Shop",
              activeIcon: SvgPicture.asset(Assets.icons.shop),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.icons.explore),
              label: "Explore",
              activeIcon: SvgPicture.asset(
                Assets.icons.explore,
                colorFilter: ColorFilter.mode(AppColors.green, BlendMode.srcIn),
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.icons.cart),
              label: "Cart",
              activeIcon: SvgPicture.asset(
                Assets.icons.cart,
                colorFilter: ColorFilter.mode(AppColors.green, BlendMode.srcIn),
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.icons.like),
              label: "Favourite",
              activeIcon: SvgPicture.asset(
                Assets.icons.like,
                colorFilter: ColorFilter.mode(AppColors.green, BlendMode.srcIn),
              ),
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(Assets.icons.account),
              label: "Account",
              activeIcon: SvgPicture.asset(
                Assets.icons.account,
                colorFilter: ColorFilter.mode(AppColors.green, BlendMode.srcIn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
