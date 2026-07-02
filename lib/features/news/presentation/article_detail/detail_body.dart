part of '../article_detail_page.dart';

class _DetailBody extends StatelessWidget {
  const _DetailBody({required this.article});

  final Article article;

  static TextStyle? _bodyStyle(ThemeData theme) =>
      theme.textTheme.bodyMedium?.copyWith(
        fontSize: 15,
        height: 1.65,
        color: AppColors.ink,
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.xl,
        AppSpacing.page,
        AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryTag(category: article.category),
              if (article.isPremium) ...[
                const SizedBox(width: AppSpacing.sm),
                const PremiumBadge(),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(article.title, style: theme.textTheme.displaySmall),
          const SizedBox(height: AppSpacing.md),
          ArticleMeta(article: article),
          const SizedBox(height: AppSpacing.lg),
          const Divider(),
          const SizedBox(height: AppSpacing.lg),
          Text(
            article.excerpt,
            style: theme.textTheme.titleMedium?.copyWith(
              height: 1.5,
              color: AppColors.ink,
            ),
          ),
          if (article.body.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            if (article.isPremium)
              _PremiumBody(
                paragraph: article.body.first,
                bodyStyle: _bodyStyle(theme),
              )
            else
              for (final paragraph in article.body) ...[
                Text(paragraph, style: _bodyStyle(theme)),
                const SizedBox(height: AppSpacing.md),
              ],
          ],
        ],
      ),
    );
  }
}
