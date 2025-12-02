import 'package:dio/dio.dart';
import 'package:newsapi/core/services/news/news_repository.dart';
import 'package:newsapi/core/utils/dio/dio.dart';
import 'package:newsapi/features/news/models/article.dart/article.dart';

class NewsRepositoryImpl implements NewsRepository {
  final Dio _dio = DioClient().dio;

  @override
  Future<List<Article>> getNews([String? query]) async {
    try {
      final response = await _dio.get(
        '/everything',
        queryParameters: {..._dio.options.queryParameters, 'q': query ?? 'All'},
      );
      if (response.statusCode == 200) {
        return (response.data['articles'] as List<dynamic>)
            .map((e) => Article.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
