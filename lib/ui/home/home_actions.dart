sealed class HomeActions {}

class ChangeIndexAction extends HomeActions {
  final int index;

  ChangeIndexAction(this.index);
}

class OnSearchIconPressActio extends HomeActions{}



sealed class HomeUIAction {}

class GoBack extends HomeUIAction{}
class GoToSearch extends HomeUIAction{}