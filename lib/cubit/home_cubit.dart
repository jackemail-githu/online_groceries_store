import 'dart:convert';
import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:online_groceries_store/cubit/home_state.dart';
import 'package:online_groceries_store/model/product_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:http/http.dart' as http;

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState()) {
    getData();
  }

  Future<void> saveToCache(String fileLink, String name) async {
    final response = await http.get(Uri.parse(fileLink));

    if(response.statusCode == 200) {
      print("Internet install qilindi");
      final file = await showCachePath('$name.png');
      await file.writeAsBytes(response.bodyBytes);
      print(file.path);
      print('malumot yozildi');
      // ScaffoldMessenger.of(context).showSnackBar();
    }
  }

  Future<File> showCachePath(String fileName) async{
    final dir = await getApplicationCacheDirectory();
    final path = p.join(dir.path, fileName);

    return File(path);
  }

  Future<void> getData() async{
    try {
      final response = await rootBundle.loadString("assets/mock/mock_data.json");
      final decodeData = await json.decode(response);
      final ProductModel data = ProductModel.fromJson(decodeData);

      emit(HomeSuccessState(products: data));
    } catch(e) {
      emit(HomeErrorState());
    }
  }
}