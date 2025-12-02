import 'package:newsapi/features/news/models/article.dart/article.dart';

abstract class NewsRepository {
  Future<List<Article>> getNews([String? query]);
}
