import 'package:flutter/material.dart';
import '../../../core/models/articles_response/Article.dart';
import '../../../core/models/category_model.dart';
import '../home_tabs/categories_tab.dart';
import '../home_tabs/view_tab.dart';
import '../home_tabs/details_tab.dart';
import '../home_tabs/custom_modal_screen.dart';

class HomeProvider extends ChangeNotifier {
  final TextEditingController searchCtrl = TextEditingController();
  String pageTitle = "Home";
  int currentTab = 0;
  int? categoryIndex;
  bool isOnHome = true;
  bool searching = false;
  Article? currentArticle;

  List<Widget> tabs = const [CategoriesTab(), ViewTab(), DetailsTab()];

  void startSearch() {
    searching = true;
    notifyListeners();
  }

  void clearSearch() {
    searchCtrl.clear();
    notifyListeners();
  }

  void cancelSearch() {
    searching = false;
    searchCtrl.clear();
    notifyListeners();
  }

  void goToHome() {
    pageTitle = "Home";
    categoryIndex = null;
    currentTab = 0;
    isOnHome = true;
    notifyListeners();
  }

  void goToSources(int index) {
    categoryIndex = index;
    pageTitle = CategoryModel.categories[index].name;
    currentTab = 1;
    isOnHome = false;
    notifyListeners();
  }

  void goToDetails() {
    currentTab = 2;
    pageTitle = "";
    isOnHome = false;
    notifyListeners();
  }

  void openModal(BuildContext context, Article article) {
    currentArticle = article;
    showModalBottomSheet(
      useSafeArea: true,
      context: context,
      builder: (_) => CustomModalScreen(provider: this, article: article),
    );
  }

  String formatDateTime(String text) {
    if (text.length > 3) {
      String formatted = text.substring(0, text.length - 4);
      formatted = formatted
          .replaceAll("T", " ")
          .replaceAll("Z", "")
          .replaceAll("-", "/");
      return formatted;
    }
    return text;
  }
}
