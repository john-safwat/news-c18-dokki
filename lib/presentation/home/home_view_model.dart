import 'package:flutter/material.dart';
import 'package:news_c18_dokki/core/base/base_view_model.dart';
import 'package:news_c18_dokki/data/models/category.dart';
import 'package:news_c18_dokki/presentation/home/home_screen_navigator.dart';
import 'package:news_c18_dokki/presentation/home/models/selected_tab.dart';

class HomeViewModel extends BaseViewModel<HomeScreenNavigator>{

  Category? selectedCategory;
  String appBarTitle = "Home";
  SelectedTab selectedTab = SelectedTab.homeTab;

  void changeSelectedCategory(Category? selectedCategory){
    this.selectedCategory = selectedCategory;
    appBarTitle = selectedCategory?.name ?? "Home";
    if(selectedCategory == null){
      selectedTab = SelectedTab.homeTab;
      print("close drawer");
      navigator!.closeDrawer();
    }else{
      selectedTab = SelectedTab.newsTab;
    }
    notifyListeners();
  }

}