import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:online_groceries_store/screen/home_screen.dart';

class MainCubit extends Cubit<int> {
  MainCubit() : super(0);

  int currentIndex = 0;

  List<Widget> screens = [
    HomeScreen(),
    Center(child: Icon(Icons.explore, size: 70)),
    Center(child: Icon(Icons.card_travel, size: 70)),
    Center(child: Icon(Icons.favorite_border, size: 70)),
    Center(child: Icon(Icons.person_outline, size: 70))
  ];

  void changeIndex(int index) {
    currentIndex = index;
    emit(currentIndex);
  }
}
