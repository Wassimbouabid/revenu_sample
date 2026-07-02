import 'package:flutter/material.dart';

import '../domain/article.dart';
import 'article_detail_page.dart';
import 'section_articles_page.dart';

extension NewsNavigation on BuildContext {
  void pushArticle(Article article) {
    Navigator.of(this).push(
      MaterialPageRoute<void>(
        builder: (_) => ArticleDetailPage(article: article),
      ),
    );
  }

  void pushSection(String title, List<Article> articles) {
    Navigator.of(this).push(
      MaterialPageRoute<void>(
        builder: (_) => SectionArticlesPage(title: title, articles: articles),
      ),
    );
  }
}
