import 'news_category.dart';

class Article {
  const Article({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.category,
    required this.author,
    required this.publishedAt,
    required this.readMinutes,
    this.body = const [],
    this.image,
    this.isPremium = false,
    this.seed = 0,
  });

  final String id;
  final String title;
  final String excerpt;
  final NewsCategory category;
  final String author;
  final DateTime publishedAt;
  final int readMinutes;
  final List<String> body;
  final String? image;
  final bool isPremium;
  final int seed;
}
