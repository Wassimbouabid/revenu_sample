import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../features/news/domain/news_category.dart';

part 'article_thumbnail/painted_thumbnail.dart';

class ArticleThumbnail extends StatelessWidget {
  const ArticleThumbnail({
    required this.category,
    required this.seed,
    this.image,
    this.showIcon = true,
    this.cacheWidth,
    super.key,
  });

  final NewsCategory category;
  final int seed;

  final String? image;

  final bool showIcon;

  final int? cacheWidth;

  @override
  Widget build(BuildContext context) {
    final placeholder = _PaintedThumbnail(
      category: category,
      seed: seed,
      showIcon: showIcon && image == null,
    );

    if (image == null) {
      return RepaintBoundary(child: placeholder);
    }

    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          placeholder,
          Image.asset(
            image!,
            fit: BoxFit.cover,
            cacheWidth: cacheWidth,
            filterQuality: FilterQuality.medium,
            frameBuilder: (context, child, frame, wasSyncLoaded) {
              if (wasSyncLoaded) return child;
              return AnimatedOpacity(
                opacity: frame == null ? 0 : 1,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                child: child,
              );
            },
            errorBuilder: (context, error, stack) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
