import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapi/core/services/news/news_repository_impl.dart';
import 'package:newsapi/features/news/controller/news_cubit.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key, required this.child});

  final MaterialApp child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => NewsCubit(NewsRepositoryImpl())..getNews(),
        ),
      ],
      child: child,
    );
  }
}
