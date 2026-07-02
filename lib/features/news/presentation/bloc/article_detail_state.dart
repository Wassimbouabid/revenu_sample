import 'package:equatable/equatable.dart';

import '../../domain/article.dart';

class ArticleDetailState extends Equatable {
  const ArticleDetailState({
    required this.article,
    this.related = const [],
    this.showTitle = false,
  });

  final Article article;
  final List<Article> related;

  final bool showTitle;

  ArticleDetailState copyWith({
    List<Article>? related,
    bool? showTitle,
  }) {
    return ArticleDetailState(
      article: article,
      related: related ?? this.related,
      showTitle: showTitle ?? this.showTitle,
    );
  }

  @override
  List<Object?> get props => [article, related, showTitle];
}
