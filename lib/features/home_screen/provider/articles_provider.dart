import 'package:flutter/foundation.dart';
import 'package:news/config/api/api_service.dart';
import '../../../core/models/articles_response/Article.dart';
import '../../../core/models/sources_response/Sources.dart';

class ArticlesProvider extends ChangeNotifier {
  List<Article> items = [];
  bool loading = false;
  String? message;
  String? query;

  Future<void> fetch(Source src, [String? key]) async {
    loading = true;
    notifyListeners();

    final result = await ApiService.getArticles(src, key);

    result.fold(
      (data) {
        items = data;
        loading = false;
        notifyListeners();
      },
      (err) {
        message = err;
        loading = false;
        notifyListeners();
      },
    );
  }
}
