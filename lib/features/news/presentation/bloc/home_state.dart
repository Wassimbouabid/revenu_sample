import 'package:equatable/equatable.dart';

import '../../domain/article.dart';
import '../../domain/market_quote.dart';
import '../../domain/news_category.dart';

enum HomeStatus { initial, loading, ready, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.dateLabel = '',
    this.highlights = const [],
    this.latest = const [],
    this.mostRead = const [],
    this.markets = const [],
    this.rubriques = const [],
    this.selectedCategory,
  });

  final HomeStatus status;

  final String dateLabel;

  final List<Article> highlights;
  final List<Article> latest;
  final List<Article> mostRead;
  final List<MarketQuote> markets;
  final List<NewsCategory> rubriques;

  final NewsCategory? selectedCategory;

  bool get isReady => status == HomeStatus.ready;

  List<Article> get visibleArticles => selectedCategory == null
      ? latest
      : latest
          .where((a) => a.category == selectedCategory)
          .toList(growable: false);

  List<Article> get allNews {
    final seen = <String>{};
    return [...latest, ...mostRead]
        .where((a) => seen.add(a.id))
        .toList(growable: false);
  }

  static const Object _unset = Object();

  HomeState copyWith({
    HomeStatus? status,
    String? dateLabel,
    List<Article>? highlights,
    List<Article>? latest,
    List<Article>? mostRead,
    List<MarketQuote>? markets,
    List<NewsCategory>? rubriques,
    Object? selectedCategory = _unset,
  }) {
    return HomeState(
      status: status ?? this.status,
      dateLabel: dateLabel ?? this.dateLabel,
      highlights: highlights ?? this.highlights,
      latest: latest ?? this.latest,
      mostRead: mostRead ?? this.mostRead,
      markets: markets ?? this.markets,
      rubriques: rubriques ?? this.rubriques,
      selectedCategory: identical(selectedCategory, _unset)
          ? this.selectedCategory
          : selectedCategory as NewsCategory?,
    );
  }

  @override
  List<Object?> get props => [
        status,
        dateLabel,
        highlights,
        latest,
        mostRead,
        markets,
        rubriques,
        selectedCategory,
      ];
}
