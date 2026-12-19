import 'package:flutter/material.dart';
import 'package:new_c21_online/core/base/base_navigator.dart';
import 'package:new_c21_online/ui/home/home_navigator.dart';

abstract class BaseViewModel<N extends BaseNavigator> extends ChangeNotifier {
  N? navigator;
}
