import 'package:flutter/material.dart';
import 'package:home_service_app/core/res/const_values.dart';
import '../model/category_model.dart';
import '../model/service_model.dart';

class HomeController {

  static List<CategoryModel> categories = ConstsManager.categories;
  static List<ServiceModel> listServiceModel = ConstsManager.listServiceModel;

  int selectedNavIndex = 0;

  void onNavTap(int index) {
    selectedNavIndex = index;
  }
}
