import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/article_thumbnail.dart';
import '../../../../core/widgets/category_tag.dart';
import '../../domain/article.dart';
import 'article_hero_tag.dart';
import 'article_meta.dart';

class ArticleListTile extends StatelessWidget {
  const ArticleListTile({
    required this.article,
    this.onTap,
    this.enableHero = true,
    super.key,
  });

  final Article article;
  final VoidCallback? onTap;

  final bool enableHero;

  @override
  Widget build(BuildContext context) {
    Widget thumbnail = ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: SizedBox(
        width: 104,
        height: 84,
        child: ArticleThumbnail(
          category: article.category,
          seed: article.seed,
          image: article.image,
          cacheWidth: (104 * MediaQuery.devicePixelRatioOf(context)).round(),
        ),
      ),
    );
    if (enableHero) {
      thumbnail = Hero(tag: articleHeroTag(article.id), child: thumbnail);
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              thumbnail,
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CategoryTag(category: article.category),
                        if (article.isPremium) ...[
                          const SizedBox(width: AppSpacing.sm),
                          const Icon(
                            Icons.lock,
                            size: 12,
                            color: AppColors.inkFaint,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    ArticleMeta(article: article),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
