import 'package:flutter/material.dart';

import '../../features/news/domain/news_category.dart';

class CategoryTag extends StatelessWidget {
  const CategoryTag({
    required this.category,
    this.onDark = false,
    super.key,
  });

  final NewsCategory category;

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final bg = onDark
        ? Colors.white.withValues(alpha: 0.18)
        : category.color.withValues(alpha: 0.12);
    final fg = onDark ? Colors.white : category.color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        category.label.toUpperCase(),
        style: TextStyle(
          color: fg,
          fontSize: 10.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
