import 'package:flutter/material.dart';
import 'package:new_c21_online/core/base/base_view_model.dart';
import 'package:new_c21_online/ui/home/home_navigator.dart';

class HomeViewModel extends BaseViewModel<HomeNavigator> {
  // 1- data
  int index = -1;

  // 2- logic
  void changeSelectedIndex(int index) {
    this.index = index;
    if (index == -1) {
      navigator?.goBack();
    }
    notifyListeners();
  }


  void navigateToSearch(){
    navigator?.goToSearchScreen();
  }
}
