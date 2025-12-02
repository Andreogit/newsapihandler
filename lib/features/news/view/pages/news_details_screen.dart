import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapi/core/theme/fonts/fonts.dart';
import 'package:newsapi/core/widgets/app_back_button.dart';
import 'package:newsapi/core/widgets/app_scaffold.dart';
import 'package:newsapi/features/news/controller/news_cubit.dart';
import 'package:newsapi/features/news/controller/news_state.dart';
import 'package:newsapi/features/news/models/article.dart/article.dart';
import 'package:collection/collection.dart';

class NewsDetailsScreen extends StatelessWidget {
  const NewsDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                AppBackButton(),
                SizedBox(width: 16),
                Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text('Discover', style: AppFonts.header)],
                ),
                Spacer(),
                SizedBox(width: 66),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: BlocBuilder<NewsCubit, NewsState>(
                  buildWhen:
                      (previous, current) =>
                          previous.selectedArticleId !=
                          current.selectedArticleId,
                  builder: (context, state) {
                    final Article? article = state.articles.firstWhereOrNull(
                      (element) => element.uuid == state.selectedArticleId,
                    );
                    return article == null
                        ? SizedBox()
                        : Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Spacer(),
                                        Text(
                                          'Author: ${article.author}',
                                          style: AppFonts.text.copyWith(
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10),
                                    Text(article.title, style: AppFonts.header),
                                  ],
                                ),
                              ),
                              SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: CachedNetworkImage(
                                  imageUrl: article.urlToImage,
                                  placeholder:
                                      (context, url) =>
                                          CircularProgressIndicator(),
                                  errorWidget:
                                      (context, url, error) =>
                                          Icon(Icons.error),
                                ),
                              ),
                              SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                ),
                                child: Text(
                                  article.description,
                                  style: AppFonts.textMedium,
                                  textAlign: TextAlign.justify,
                                ),
                              ),
                            ],
                          ),
                        );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
