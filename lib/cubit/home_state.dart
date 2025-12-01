import 'package:online_groceries_store/model/product_model.dart';

abstract class HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final ProductModel products;

  HomeSuccessState({required this.products});
}

class HomeErrorState extends HomeState {}
