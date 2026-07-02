import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/relative_time.dart';
import '../../domain/article.dart';

class ArticleMeta extends StatelessWidget {
  const ArticleMeta({
    required this.article,
    this.onDark = false,
    super.key,
  });

  final Article article;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final color =
        onDark ? Colors.white.withValues(alpha: 0.85) : AppColors.inkFaint;
    final style = TextStyle(
      fontSize: 12,
      color: color,
      fontWeight: FontWeight.w500,
    );

    return Row(
      children: [
        Flexible(
          child: Text(
            article.author,
            overflow: TextOverflow.ellipsis,
            style: style.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        Text('  ·  ${relativeTime(article.publishedAt)}', style: style),
        Text('  ·  ${article.readMinutes} min', style: style),
      ],
    );
  }
}
