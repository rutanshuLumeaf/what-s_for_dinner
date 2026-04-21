part of 'dashboard.dart';

final class DashboardProvider extends BaseProvider {
  DashboardProvider({required super.context});

  DashboardTab selectedTab = DashboardTab.home;

  void selectTab(DashboardTab tab) {
    if (selectedTab != tab) {
      selectedTab = tab;
      notifyListeners();
    }
  }

  void onClickAddRecipe() {
   context.navigator.pushNamed(CreateRecipeScreen.routeName);
  }

}


