import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:revenu_sample/features/news/data/news_repository.dart';
import 'package:revenu_sample/features/news/domain/article.dart';
import 'package:revenu_sample/features/news/domain/market_quote.dart';
import 'package:revenu_sample/features/news/domain/news_category.dart';
import 'package:revenu_sample/features/news/presentation/bloc/home_bloc.dart';
import 'package:revenu_sample/features/news/presentation/bloc/home_event.dart';
import 'package:revenu_sample/features/news/presentation/bloc/home_state.dart';

class _ThrowingRepository implements NewsRepository {
  const _ThrowingRepository();

  @override
  Article featured() => throw StateError('boom');

  @override
  List<Article> highlights() => throw StateError('boom');

  @override
  List<Article> latest() => throw StateError('boom');

  @override
  List<Article> mostRead() => throw StateError('boom');

  @override
  List<MarketQuote> markets() => throw StateError('boom');

  @override
  List<NewsCategory> rubriques() => throw StateError('boom');

  @override
  List<Article> related(Article article) => throw StateError('boom');
}

void main() {
  const repository = FakeNewsRepository();

  HomeBloc build({NewsRepository repo = repository}) => HomeBloc(
        repository: repo,
        clock: () => DateTime(2025, 3, 18),
        loadDelay: Duration.zero,
      );

  group('HomeBloc', () {
    test('initial state is HomeStatus.initial', () {
      final bloc = build();
      expect(bloc.state.status, HomeStatus.initial);
      expect(bloc.state.selectedCategory, isNull);
      expect(bloc.state.dateLabel, isEmpty);
      bloc.close();
    });

    blocTest<HomeBloc, HomeState>(
      'emits [loading, ready] with populated content and date on HomeStarted',
      build: build,
      act: (bloc) => bloc.add(const HomeStarted()),
      expect: () => [
        isA<HomeState>().having((s) => s.status, 'status', HomeStatus.loading),
        isA<HomeState>()
            .having((s) => s.status, 'status', HomeStatus.ready)
            .having((s) => s.dateLabel, 'dateLabel', 'Mardi 18 mars')
            .having((s) => s.highlights, 'highlights', isNotEmpty)
            .having((s) => s.latest, 'latest', isNotEmpty)
            .having((s) => s.markets, 'markets', isNotEmpty),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'emits [loading, failure] when the repository throws',
      build: () => build(repo: const _ThrowingRepository()),
      act: (bloc) => bloc.add(const HomeStarted()),
      expect: () => [
        isA<HomeState>().having((s) => s.status, 'status', HomeStatus.loading),
        isA<HomeState>().having((s) => s.status, 'status', HomeStatus.failure),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'selecting a rubrique filters visibleArticles without reloading',
      build: build,
      act: (bloc) async {
        bloc.add(const HomeStarted());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const HomeRubriqueSelected(NewsCategory.immobilier));
      },
      skip: 2,
      expect: () => [
        isA<HomeState>()
            .having(
              (s) => s.selectedCategory,
              'selectedCategory',
              NewsCategory.immobilier,
            )
            .having(
              (s) => s.visibleArticles.every(
                (a) => a.category == NewsCategory.immobilier,
              ),
              'all visible articles are Immobilier',
              isTrue,
            ),
      ],
    );

    blocTest<HomeBloc, HomeState>(
      'deselecting a rubrique (null) clears the filter',
      build: build,
      seed: () => const HomeState(
        status: HomeStatus.ready,
        selectedCategory: NewsCategory.bourse,
      ),
      act: (bloc) => bloc.add(const HomeRubriqueSelected(null)),
      expect: () => [
        isA<HomeState>().having(
          (s) => s.selectedCategory,
          'selectedCategory',
          isNull,
        ),
      ],
    );

    test('allNews merges latest and mostRead without duplicates', () {
      final state = HomeState(
        latest: repository.latest(),
        mostRead: repository.mostRead(),
      );
      final ids = state.allNews.map((a) => a.id).toList();
      expect(ids.toSet().length, ids.length);
      expect(ids.length,
          repository.latest().length + repository.mostRead().length);
    });
  });
}
