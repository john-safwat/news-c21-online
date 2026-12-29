import 'package:flutter/material.dart';

@immutable
class HomeState {
  final int index ;

  const HomeState({this.index = -1});

  HomeState copy({int? index}){
    return HomeState(index: index??this.index);
  }
}