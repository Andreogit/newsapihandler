import 'package:flutter/material.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        Navigator.pop(context);
      },
      iconSize: 36,
      padding: EdgeInsets.zero,
      icon: Icon(Icons.chevron_left_rounded, color: color ?? Colors.black),
    );
  }
}
