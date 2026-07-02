import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:revenu_sample/app.dart';
import 'package:revenu_sample/features/news/data/news_repository.dart';
import 'package:revenu_sample/features/news/presentation/article_detail_page.dart';
import 'package:revenu_sample/features/news/presentation/bloc/home_bloc.dart';
import 'package:revenu_sample/features/news/presentation/bloc/home_event.dart';
import 'package:revenu_sample/features/news/presentation/home_page.dart';
import 'package:revenu_sample/features/news/presentation/section_articles_page.dart';
import 'package:revenu_sample/features/news/presentation/widgets/article_list_tile.dart';
import 'package:revenu_sample/features/news/presentation/widgets/home_sliver_app_bar.dart';
import 'package:revenu_sample/features/news/presentation/widgets/related_article_card.dart';
import 'package:revenu_sample/features/news/presentation/widgets/rubrique_chips.dart';

Widget _wrapHome() => RepositoryProvider<NewsRepository>(
      create: (_) => const FakeNewsRepository(),
      child: MaterialApp(
        home: BlocProvider(
          create: (context) =>
              HomeBloc(repository: context.read<NewsRepository>())
                ..add(const HomeStarted()),
          child: const Scaffold(body: HomePage()),
        ),
      ),
    );

void main() {
  testWidgets('Home renders the brand, featured headline and rubriques',
      (tester) async {
    await tester.pumpWidget(const LeRevenuApp());
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Image &&
            w.image is AssetImage &&
            (w.image as AssetImage).assetName ==
                'assets/images/revenu_logo.png',
      ),
      findsOneWidget,
    );

    const repo = FakeNewsRepository();
    expect(find.text(repo.highlights().first.title), findsOneWidget);

    expect(find.byType(RubriqueChips), findsOneWidget);
    expect(find.text('À la une'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Dernières actualités'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Dernières actualités'), findsOneWidget);
  });

  testWidgets('Selecting a rubrique filters the article list', (tester) async {
    await tester.pumpWidget(_wrapHome());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Immobilier'));
    await tester.pumpAndSettle();

    expect(find.text('Dernières actualités'), findsNothing);
    expect(find.text('Les plus lus'), findsNothing);
    expect(find.text('Immobilier'), findsWidgets);
  });

  testWidgets('Tapping an article opens the detail with the related row',
      (tester) async {
    const repo = FakeNewsRepository();
    await tester.pumpWidget(_wrapHome());
    await tester.pumpAndSettle();

    final firstHeadline = find.text(repo.latest().first.title);
    await tester.scrollUntilVisible(
      firstHeadline,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(firstHeadline);
    await tester.pumpAndSettle();

    expect(find.byType(ArticleDetailPage), findsOneWidget);

    final relatedHeader = find.text('Sur le même thème');
    await tester.scrollUntilVisible(
      relatedHeader,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(relatedHeader, findsOneWidget);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(find.byType(RelatedArticleCard), findsWidgets);
  });

  testWidgets('Tapping "Tout voir" opens the generic section page',
      (tester) async {
    await tester.pumpWidget(_wrapHome());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tout voir').first);
    await tester.pumpAndSettle();

    expect(find.byType(SectionArticlesPage), findsOneWidget);
    expect(find.byType(ArticleListTile), findsWidgets);
  });

  testWidgets('Premium article locks the body behind a paywall',
      (tester) async {
    const repo = FakeNewsRepository();
    final premium = repo.latest().firstWhere((a) => a.isPremium);

    await tester.pumpWidget(
      RepositoryProvider<NewsRepository>(
        create: (_) => repo,
        child: MaterialApp(home: ArticleDetailPage(article: premium)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(premium.excerpt), findsOneWidget);
    expect(find.text('Contenu réservé aux abonnés'), findsOneWidget);
    expect(find.text('Débloquer avec Premium'), findsOneWidget);
  });

  testWidgets('Pull-to-refresh shows its indicator below the app bar',
      (tester) async {
    await tester.pumpWidget(_wrapHome());
    await tester.pumpAndSettle();

    await tester.fling(
      find.byType(CustomScrollView).first,
      const Offset(0, 300),
      1000,
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));

    final indicator = find.byType(RefreshProgressIndicator);
    expect(indicator, findsOneWidget);
    expect(
      tester.getTopLeft(indicator).dy,
      greaterThanOrEqualTo(HomeSliverAppBar.pinnedHeight),
    );

    await tester.pumpAndSettle();
  });

  testWidgets('Free article shows the full body (no paywall)', (tester) async {
    const repo = FakeNewsRepository();
    final free = repo.latest().firstWhere((a) => !a.isPremium);

    await tester.pumpWidget(
      RepositoryProvider<NewsRepository>(
        create: (_) => repo,
        child: MaterialApp(home: ArticleDetailPage(article: free)),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Contenu réservé aux abonnés'), findsNothing);
  });

  testWidgets('Selecting an empty rubrique shows the empty state',
      (tester) async {
    await tester.pumpWidget(_wrapHome());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bourse'));
    await tester.pumpAndSettle();

    expect(
      find.text('Aucun article dans cette rubrique pour le moment.'),
      findsOneWidget,
    );
  });

  testWidgets('Section page shows an empty state when there are no articles',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SectionArticlesPage(title: 'Test', articles: []),
      ),
    );

    expect(find.text('Aucun article pour le moment.'), findsOneWidget);
  });
}
