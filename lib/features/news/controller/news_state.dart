// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:newsapi/features/news/models/article.dart/article.dart';

class NewsState extends Equatable {
  const NewsState({
    this.isLoading = false,
    this.articles = const [],
    this.selectedArticleId = '',
    this.newsQuery = 'All',
  });

  final bool isLoading;
  final List<Article> articles;
  final String selectedArticleId;
  final String newsQuery;
  @override
  List<Object> get props => [isLoading, articles, selectedArticleId, newsQuery];

  NewsState copyWith({
    bool? isLoading,
    List<Article>? articles,
    String? selectedArticleId,
    String? newsQuery,
  }) {
    return NewsState(
      isLoading: isLoading ?? this.isLoading,
      articles: articles ?? this.articles,
      selectedArticleId: selectedArticleId ?? this.selectedArticleId,
      newsQuery: newsQuery ?? this.newsQuery,
    );
  }
}
