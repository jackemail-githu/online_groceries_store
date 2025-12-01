import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:online_groceries_store/cubit/home_cubit.dart';
import 'package:online_groceries_store/model/product_model.dart';
import 'package:shimmer/shimmer.dart';
import '../color/app_colors.dart';
import 'add_button_widget.dart';

class ProductCardsWidget extends StatelessWidget {
  const ProductCardsWidget({
    super.key,
    required this.product,
    required this.name,
  });

  final List<dynamic> product;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 15),
      width: 180,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300, width: 1.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            product.first,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress != null) {
                return Shimmer.fromColors(
                  baseColor: AppColors.lightGrey,
                  highlightColor: AppColors.white,
                  child: Center(
                    child: Container(
                      margin: EdgeInsets.only(top: 10),
                      height: 120,
                      width: 150,
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                );
              } else {
                return child;
              }
            },
            fit: BoxFit.contain,
            width: double.infinity,
            height: 130,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Product name",
                  style: GoogleFonts.roboto(
                    color: AppColors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "quantity",
                  style: GoogleFonts.roboto(
                    color: AppColors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$price",
                      style: GoogleFonts.roboto(
                        color: AppColors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    AddButtonWidget(
                      onPressed: () {
                        context.read<HomeCubit>().saveToCache(
                          product.first,
                          name,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
