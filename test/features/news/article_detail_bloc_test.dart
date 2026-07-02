import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:revenu_sample/features/news/data/news_repository.dart';
import 'package:revenu_sample/features/news/presentation/bloc/article_detail_bloc.dart';
import 'package:revenu_sample/features/news/presentation/bloc/article_detail_event.dart';
import 'package:revenu_sample/features/news/presentation/bloc/article_detail_state.dart';

void main() {
  const repository = FakeNewsRepository();
  final article = repository.latest().first;

  ArticleDetailBloc build() =>
      ArticleDetailBloc(repository: repository, article: article);

  group('ArticleDetailBloc', () {
    test('initial state carries the article and its related articles', () {
      final bloc = build();
      expect(bloc.state.article, article);
      expect(bloc.state.related, isNotEmpty);
      expect(bloc.state.related.any((a) => a.id == article.id), isFalse);
      expect(bloc.state.showTitle, isFalse);
      bloc.close();
    });

    blocTest<ArticleDetailBloc, ArticleDetailState>(
      'reveals the title once scrolled past the collapse threshold',
      build: build,
      act: (bloc) => bloc.add(const ArticleDetailScrolled(400)),
      expect: () => [
        isA<ArticleDetailState>().having((s) => s.showTitle, 'showTitle', true),
      ],
    );

    blocTest<ArticleDetailBloc, ArticleDetailState>(
      'stays hidden while scrolled within the expanded header',
      build: build,
      act: (bloc) => bloc.add(const ArticleDetailScrolled(50)),
      expect: () => const <ArticleDetailState>[],
    );

    blocTest<ArticleDetailBloc, ArticleDetailState>(
      'only emits when the visibility actually flips',
      build: build,
      act: (bloc) => bloc
        ..add(const ArticleDetailScrolled(400))
        ..add(const ArticleDetailScrolled(420))
        ..add(const ArticleDetailScrolled(10)),
      expect: () => [
        isA<ArticleDetailState>().having((s) => s.showTitle, 'showTitle', true),
        isA<ArticleDetailState>()
            .having((s) => s.showTitle, 'showTitle', false),
      ],
    );
  });
}
