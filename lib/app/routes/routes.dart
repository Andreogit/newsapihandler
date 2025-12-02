import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:newsapi/features/home/view/home_screen.dart';
import 'package:newsapi/features/news/view/pages/news_details_screen.dart';

import 'route_paths.dart';

final List<RouteBase> appRoutes = [
  GoRoute(
    path: RoutePaths.home,
    builder: (BuildContext context, GoRouterState state) {
      return const HomeScreen();
    },
    routes: [
      GoRoute(
        path: 'details',
        builder: (BuildContext context, GoRouterState state) {
          return const NewsDetailsScreen();
        },
      ),
    ],
  ),
];
