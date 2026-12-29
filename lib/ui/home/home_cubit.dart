import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:new_c21_online/ui/home/home_actions.dart';
import 'package:new_c21_online/ui/home/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState());

  void doAction(HomeActions action) {
    switch (action) {
      case ChangeIndexAction():
        {
          _changeSelectedIndex(action.index);
        }
      case OnSearchIconPressActio():{
        _goToSearch();
      }
    }
  }

  final StreamController<HomeUIAction> _controller =
      StreamController.broadcast();

  Stream<HomeUIAction> get actionStream => _controller.stream;

  void _changeSelectedIndex(int index) {
    emit(state.copy(index: index));
    if (index == -1) {
      _controller.add(GoBack());
    }
  }

  void _goToSearch() {
    _controller.add(GoToSearch());
  }
}
