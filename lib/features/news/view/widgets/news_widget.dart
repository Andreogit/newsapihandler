import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:newsapi/app/routes/route_paths.dart';
import 'package:newsapi/core/theme/fonts/fonts.dart';
import 'package:newsapi/features/news/controller/news_cubit.dart';
import 'package:newsapi/features/news/controller/news_state.dart';
import 'package:newsapi/features/news/models/article.dart/article.dart';
import 'package:newsapi/features/news/view/widgets/filter_button.dart';
import 'package:newsapi/features/news/view/widgets/search_bar.dart';

const int carouselItemCount = 5;

class NewsWidget extends StatelessWidget {
  const NewsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> filterList = [
      'All',
      'Politic',
      'Sport',
      'Education',
      'Health',
    ];
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 16),
              Text('Breaking news', style: AppFonts.header),
            ],
          ),
          SizedBox(height: 5),
          CarouselWidget(),
          SizedBox(height: 8),
          AppSearchBar(
            onSearch: (value) {
              context.read<NewsCubit>().searchNews(value);
            },
          ),
          SizedBox(height: 8),
          FiltersWidget(filterList: filterList),
          SizedBox(height: 10),
          // Expanded(child:
          ArticlesWidget(),
          //  ),
        ],
      ),
    );
  }
}

class CarouselWidget extends StatelessWidget {
  const CarouselWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return CarouselSlider.builder(
          itemCount: carouselItemCount,
          itemBuilder:
              (context, index, realIndex) => BlocBuilder<NewsCubit, NewsState>(
                buildWhen: (prev, curr) => prev.articles != curr.articles,
                builder: (context, state) {
                  if (state.articles.isEmpty) {
                    return SizedBox();
                  }
                  return GestureDetector(
                    onTap: () {
                      context.read<NewsCubit>().selectArticle(
                        state.articles[index].uuid,
                      );
                      context.go(RoutePaths.newsDetails);
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Stack(
                        children: [
                          CachedNetworkImage(
                            imageUrl: state.articles[index].urlToImage,
                            fit: BoxFit.cover,
                            placeholder:
                                (context, url) =>
                                    Center(child: CircularProgressIndicator()),
                            errorWidget:
                                (context, url, error) => Icon(Icons.error),
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 100,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.8),
                                    Colors.black.withOpacity(0.5),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 15,
                            right: 15,
                            child: Text(
                              state.articles[index].title,
                              style: AppFonts.text.copyWith(
                                color: Colors.white,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          options: CarouselOptions(
            viewportFraction: 0.9,
            height: constraints.maxWidth * 9 * 0.9 / 16 + 40,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 5),
            enlargeCenterPage: true,
          ),
        );
      },
    );
  }
}

class FiltersWidget extends StatelessWidget {
  const FiltersWidget({super.key, required this.filterList});

  final List<String> filterList;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          Expanded(
            child: BlocBuilder<NewsCubit, NewsState>(
              buildWhen:
                  (previous, current) =>
                      previous.newsQuery != current.newsQuery,
              builder: (context, state) {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filterList.length,
                  itemBuilder: (context, index) {
                    final item = filterList[index];
                    return FilterButton(
                      onTap: () {
                        context.read<NewsCubit>().getNews(item);
                      },
                      title: item,
                      first: index == 0,
                      last: index == filterList.length - 1,
                      active: item == state.newsQuery,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ArticlesWidget extends StatelessWidget {
  const ArticlesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<NewsCubit, NewsState>(
          buildWhen:
              (prev, curr) =>
                  prev.articles != curr.articles ||
                  prev.isLoading != curr.isLoading,
          builder: (context, state) {
            if (state.isLoading) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: CircularProgressIndicator(
                    strokeWidth: 4,
                    color: Colors.green,
                  ),
                ),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                if (index < carouselItemCount) {
                  return SizedBox();
                }
                final Article article = state.articles[index];
                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.read<NewsCubit>().selectArticle(article.uuid);
                        context.go(RoutePaths.newsDetails);
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 16,
                        ),
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                              child: CachedNetworkImage(
                                height: 120,
                                width: 120,
                                imageUrl: article.urlToImage,
                                fit: BoxFit.cover,
                                placeholder:
                                    (context, url) => Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                errorWidget:
                                    (context, url, error) => Icon(Icons.error),
                              ),
                            ),
                            Expanded(
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  child: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          article.title,
                                          style: AppFonts.text,
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      right: 25,
                      child: Container(
                        child:
                            article.author != null
                                ? Text(
                                  article.author ?? '',
                                  style: AppFonts.text.copyWith(
                                    color: Colors.grey.shade700,
                                    fontSize: 12,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                )
                                : SizedBox(),
                      ),
                    ),
                  ],
                );
              },
              itemCount: state.articles.length,
            );
          },
        ),
      ],
    );
  }
}
