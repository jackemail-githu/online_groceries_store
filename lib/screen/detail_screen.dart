import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:online_groceries_store/color/app_colors.dart';
import 'package:online_groceries_store/gen/assets.gen.dart';
import 'package:online_groceries_store/widget/custom_sliver_appbar_widget.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          CustomSliverAppbarWidget(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Product name",
                        style: GoogleFonts.roboto(
                          color: AppColors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      IconButton(onPressed: () {}, icon: SvgPicture.asset(Assets.icons.detailLike))
                    ],
                  ),
                  Text(
                    "Product name",
                    style: GoogleFonts.roboto(
                      color: AppColors.grey,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          IconButton(onPressed: () {}, icon: SvgPicture.asset(Assets.icons.removeDetail)),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 14, horizontal: 19),
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 1.3
                              ),
                              borderRadius: BorderRadius.circular(17)
                            ),
                            child: Center(
                              child: Text(
                                "0",
                                style: GoogleFonts.roboto(
                                  color: AppColors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          IconButton(onPressed: () {}, icon: SvgPicture.asset(Assets.icons.addDetail))
                        ],
                      ),
                      Text(
                        "\$price",
                        style: GoogleFonts.roboto(
                          color: AppColors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
