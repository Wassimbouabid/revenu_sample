import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/article_thumbnail.dart';
import '../../../../core/widgets/category_tag.dart';
import '../../../../core/widgets/premium_badge.dart';
import '../../domain/article.dart';
import 'article_meta.dart';

class FeaturedArticleCard extends StatelessWidget {
  const FeaturedArticleCard({
    required this.article,
    this.onTap,
    super.key,
  });

  final Article article;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'À la une : ${article.title}',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          onTap: onTap,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radius),
            child: SizedBox.expand(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ArticleThumbnail(
                    category: article.category,
                    seed: article.seed,
                    image: article.image,
                    showIcon: false,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Color(0xE6000000),
                        ],
                        stops: [0.0, 0.45, 1.0],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CategoryTag(
                              category: article.category,
                              onDark: true,
                            ),
                            if (article.isPremium) ...[
                              const SizedBox(width: AppSpacing.sm),
                              const PremiumBadge(onDark: true),
                            ],
                          ],
                        ),
                        const Spacer(),
                        Text(
                          article.title,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ArticleMeta(article: article, onDark: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
