import 'package:flutter/material.dart';
import 'package:newsapi/core/theme/fonts/fonts.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    this.body,
    this.title,
    this.floatingActionButton,
  });

  final Widget? body;
  final String? title;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: body,
      appBar:
          title != null
              ? AppBar(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                title: Text(title ?? '', style: AppFonts.appbar),
                elevation: 0,
              )
              : null,
      floatingActionButton: floatingActionButton,
    );
  }
}
