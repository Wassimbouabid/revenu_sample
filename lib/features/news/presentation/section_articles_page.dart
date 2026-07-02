import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../domain/article.dart';
import 'news_navigation.dart';
import 'widgets/article_list_tile.dart';

class SectionArticlesPage extends StatelessWidget {
  const SectionArticlesPage({
    required this.title,
    required this.articles,
    super.key,
  });

  final String title;
  final List<Article> articles;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.ink,
        surfaceTintColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        title: Text(title, style: theme.textTheme.titleLarge),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: articles.isEmpty
          ? const Center(
              child: Text(
                'Aucun article pour le moment.',
                style: TextStyle(color: AppColors.inkSoft),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.page,
                vertical: AppSpacing.sm,
              ),
              physics: const BouncingScrollPhysics(),
              itemCount: articles.length,
              separatorBuilder: (_, _) => const Divider(),
              itemBuilder: (context, i) => ArticleListTile(
                article: articles[i],
                enableHero: false,
                onTap: () => context.pushArticle(articles[i]),
              ),
            ),
    );
  }
}
