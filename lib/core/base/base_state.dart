import 'package:flutter/material.dart';
import 'package:new_c21_online/core/base/base_navigator.dart';
import 'package:new_c21_online/core/base/base_view_model.dart';

abstract class BaseState<W extends StatefulWidget, VM extends BaseViewModel>
    extends State<W>
    implements BaseNavigator {
  late VM viewModel = createViewModel();

  VM createViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.navigator = this;
  }

  @override
  void dispose() {
    super.dispose();
    viewModel.navigator = null;
  }
}
