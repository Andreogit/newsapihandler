import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:newsapi/core/theme/fonts/fonts.dart';
import 'package:newsapi/core/widgets/app_scaffold.dart';
import 'package:newsapi/features/news/view/widgets/news_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: "News api",
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Text(
                  '${DateFormat('EEEE, MMMM dd').format(DateTime.now())} ',
                  style: AppFonts.text,
                ),
              ],
            ),
          ),
          SizedBox(height: 5),
          Expanded(child: SingleChildScrollView(child: NewsWidget())),
        ],
      ),
    );
  }
}
