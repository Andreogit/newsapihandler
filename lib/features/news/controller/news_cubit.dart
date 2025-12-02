import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapi/core/services/news/news_repository.dart';
import 'package:newsapi/features/news/controller/news_state.dart';
import 'package:newsapi/features/news/models/article.dart/article.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this.repository) : super(const NewsState());

  final NewsRepository repository;

  Future<void> getNews([String? query]) async {
    print('getting');
    emit(state.copyWith(isLoading: true, newsQuery: query));
    final List<Article> articles = await repository.getNews(query);
    print(articles);
    emit(state.copyWith(isLoading: false, articles: articles));
  }

  void selectArticle(String id) {
    print(id);
    emit(state.copyWith(selectedArticleId: id));
  }

  Future<void> searchNews(String query) async {
    emit(state.copyWith(isLoading: true, newsQuery: query, articles: []));
    final List<Article> articles = await repository.getNews(state.newsQuery);
    emit(state.copyWith(isLoading: false, articles: articles));
  }
}
