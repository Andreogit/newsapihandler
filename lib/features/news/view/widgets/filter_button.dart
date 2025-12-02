import 'package:flutter/material.dart';
import 'package:newsapi/core/theme/fonts/fonts.dart';

class FilterButton extends StatelessWidget {
  const FilterButton({
    super.key,
    this.onTap,
    this.active = false,
    required this.title,
    this.first = false,
    this.last = false,
  });

  final void Function()? onTap;
  final bool active;
  final String title;
  final bool first;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
        onTap?.call();
      },
      child: Container(
        margin: EdgeInsets.only(right: last ? 16 : 6, left: first ? 16 : 0),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Text(
            title,
            style: AppFonts.text.copyWith(
              color: active ? Colors.white : Colors.grey.shade900,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}
