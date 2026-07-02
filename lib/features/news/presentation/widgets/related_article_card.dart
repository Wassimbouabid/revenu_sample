import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/article_thumbnail.dart';
import '../../../../core/widgets/category_tag.dart';
import '../../domain/article.dart';

part 'related_article_card/parallax_image.dart';

class RelatedArticleCard extends StatelessWidget {
  const RelatedArticleCard({
    required this.article,
    this.onTap,
    super.key,
  });

  final Article article;
  final VoidCallback? onTap;

  static const double width = 220;
  static const double _imageHeight = 120;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                child: SizedBox(
                  height: _imageHeight,
                  width: width,
                  child: article.image != null
                      ? _ParallaxImage(image: article.image!)
                      : ArticleThumbnail(
                          category: article.category,
                          seed: article.seed,
                        ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              CategoryTag(category: article.category),
              const SizedBox(height: 6),
              Text(
                article.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
