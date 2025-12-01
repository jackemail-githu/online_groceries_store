import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_groceries_store/color/app_colors.dart';
import 'package:online_groceries_store/cubit/home_cubit.dart';
import 'package:online_groceries_store/cubit/home_state.dart';
import 'package:online_groceries_store/widget/categories_title_widget.dart';
import 'package:online_groceries_store/widget/custom_search_widget.dart';
import 'package:online_groceries_store/widget/product_cards_widget.dart';
import 'package:online_groceries_store/widget/top_add_pages_widget.dart';
import '../widget/custom_app_bar_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarWidget(),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.black),
            );
          } else if (state is HomeErrorState) {
            return Center(child: Text("Ma'lumot xato"));
          } else if (state is HomeSuccessState) {
            final products = state.products;
            return SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 20,
                    ),
                    child: CustomSearchWidget(),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    height: 100,
                    child: TopAddPagesWidget(),
                  ),
                  CategoriesTitleWidget(title: "Exclusive Offer"),
                  SizedBox(
                    height: 260,
                    child: ListView.builder(
                      padding: EdgeInsets.only(left: 25, right: 10),
                      itemCount: products.products.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return ProductCardsWidget(
                          product: products.products[index].images,
                          name: products.products[index].name,
                        );
                      },
                    ),
                  ),
                  CategoriesTitleWidget(title: "Best Selling"),
                  SizedBox(
                    height: 260,
                    child: ListView.builder(
                      padding: EdgeInsets.only(left: 25, right: 10),
                      itemCount: products.products.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return ProductCardsWidget(
                          product: products.products[index].images,
                          name: products.products[index].name,
                        );
                      },
                    ),
                  ),
                  CategoriesTitleWidget(title: "Groceries"),
                  SizedBox(
                    height: 260,
                    child: ListView.builder(
                      padding: EdgeInsets.only(left: 25, right: 10),
                      itemCount: products.products.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return ProductCardsWidget(
                          product: products.products[index].images,
                          name: products.products[index].name,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
