import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:revenu_sample/features/news/data/news_repository.dart';
import 'package:revenu_sample/features/news/presentation/widgets/featured_carousel.dart';

void main() {
  testWidgets('auto-advances to the next slide after the interval',
      (tester) async {
    final articles = const FakeNewsRepository().highlights();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FeaturedCarousel(
            articles: articles,
            onArticleTap: (_) {},
            autoPlayInterval: const Duration(milliseconds: 200),
          ),
        ),
      ),
    );

    final secondTitle = find.text(articles[1].title);
    final before = tester.getTopLeft(secondTitle).dx;

    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final after = tester.getTopLeft(secondTitle).dx;
    expect(after, lessThan(before));
    expect(find.text(articles.first.title), findsNothing);
  });

  testWidgets('does not auto-play with a single article', (tester) async {
    final article = const FakeNewsRepository().featured();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FeaturedCarousel(
            articles: [article],
            onArticleTap: (_) {},
            autoPlayInterval: const Duration(milliseconds: 100),
          ),
        ),
      ),
    );

    final before = tester.getTopLeft(find.text(article.title)).dx;
    await tester.pump(const Duration(milliseconds: 300));
    final after = tester.getTopLeft(find.text(article.title)).dx;
    expect(after, before);
  });
}
