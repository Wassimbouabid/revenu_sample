import '../domain/article.dart';
import '../domain/market_quote.dart';
import '../domain/news_category.dart';

abstract interface class NewsRepository {
  Article featured();

  List<Article> highlights();

  List<Article> latest();
  List<Article> mostRead();
  List<MarketQuote> markets();
  List<NewsCategory> rubriques();

  List<Article> related(Article article);
}

const List<String> _fakeBody = [
  'Les analystes du Revenu observent une dynamique de fond qui pourrait se '
      'poursuivre dans les prochains mois, à condition que le contexte '
      'macroéconomique reste favorable. Les investisseurs particuliers ont '
      'tout intérêt à surveiller de près les prochaines publications.',
  'Dans le détail, plusieurs facteurs se conjuguent. La baisse attendue des '
      'taux directeurs, la solidité des résultats d’entreprises et un regain '
      'd’appétit pour le risque soutiennent la tendance actuelle sur '
      'l’ensemble des places européennes.',
  'Reste une inconnue de taille : l’évolution de l’inflation. Si elle venait '
      'à repartir à la hausse, le scénario pourrait être rapidement remis en '
      'cause. La prudence reste donc de mise pour construire une allocation '
      'équilibrée sur le long terme.',
];

class FakeNewsRepository implements NewsRepository {
  const FakeNewsRepository();

  DateTime get _now => DateTime.now();

  @override
  Article featured() => Article(
        id: 'a0',
        image: 'assets/images/bourse_trading.jpg',
        title:
            'Le CAC 40 franchit un nouveau record : jusqu’où peut aller la hausse ?',
        excerpt:
            'Porté par les valeurs du luxe et de la défense, l’indice parisien '
            'inscrit un plus haut historique. Nos analystes décryptent les '
            'moteurs du rallye et les risques à surveiller.',
        body: _fakeBody,
        category: NewsCategory.bourse,
        author: 'Camille Fontaine',
        publishedAt: _now.subtract(const Duration(minutes: 42)),
        readMinutes: 5,
        isPremium: true,
        seed: 7,
      );

  @override
  List<Article> highlights() => [
        featured(),
        Article(
          id: 'h1',
          image: 'assets/images/placements_pea.jpg',
          title: 'Épargne : 5 placements pour faire fructifier votre argent',
          excerpt:
              'Livrets, assurance-vie, SCPI, PEA… notre sélection pour doper '
              'le rendement de votre épargne en 2025.',
          body: _fakeBody,
          category: NewsCategory.placements,
          author: 'Antoine Lévy',
          publishedAt: _now.subtract(const Duration(hours: 1, minutes: 5)),
          readMinutes: 6,
          isPremium: true,
          seed: 11,
        ),
        Article(
          id: 'h2',
          image: 'assets/images/immobilier_scpi.jpg',
          title: 'Immobilier locatif : les villes où investir cette année',
          excerpt:
              'Rendements, tension locative, fiscalité : notre palmarès des '
              'villes les plus attractives pour un investissement locatif.',
          body: _fakeBody,
          category: NewsCategory.immobilier,
          author: 'Julien Marchand',
          publishedAt: _now.subtract(const Duration(hours: 2, minutes: 30)),
          readMinutes: 5,
          seed: 12,
        ),
      ];

  @override
  List<Article> latest() => [
        Article(
          id: 'a1',
          image: 'assets/images/immobilier_credit.jpg',
          title:
              'Immobilier : les taux de crédit repassent sous la barre des 3 %',
          excerpt:
              'Une bouffée d’air pour les primo-accédants alors que les banques '
              'assouplissent leurs conditions.',
          body: _fakeBody,
          category: NewsCategory.immobilier,
          author: 'Julien Marchand',
          publishedAt: _now.subtract(const Duration(hours: 1, minutes: 20)),
          readMinutes: 4,
          seed: 2,
        ),
        Article(
          id: 'a2',
          image: 'assets/images/assurance_vie.jpg',
          title: 'Assurance-vie : le rendement des fonds euros remonte en 2025',
          excerpt:
              'Les assureurs affichent des taux en hausse pour retenir les '
              'épargnants tentés par les livrets.',
          body: _fakeBody,
          category: NewsCategory.assurance,
          author: 'Sophie Renaud',
          publishedAt: _now.subtract(const Duration(hours: 2, minutes: 5)),
          readMinutes: 6,
          isPremium: true,
          seed: 5,
        ),
        Article(
          id: 'a3',
          image: 'assets/images/fiscalite_impots.jpg',
          title: 'Impôts 2025 : le calendrier de la déclaration dévoilé',
          excerpt:
              'Dates limites, nouveautés du barème et cases à ne pas oublier : '
              'tout ce qu’il faut savoir avant de déclarer.',
          body: _fakeBody,
          category: NewsCategory.fiscalite,
          author: 'Antoine Lévy',
          publishedAt: _now.subtract(const Duration(hours: 3, minutes: 40)),
          readMinutes: 3,
          seed: 9,
        ),
        Article(
          id: 'a4',
          image: 'assets/images/placements_pea.jpg',
          title:
              'PEA ou compte-titres : lequel choisir pour investir en 2025 ?',
          excerpt:
              'Fiscalité, plafonds, univers d’investissement : notre comparatif '
              'pour arbitrer entre les deux enveloppes.',
          body: _fakeBody,
          category: NewsCategory.placements,
          author: 'Camille Fontaine',
          publishedAt: _now.subtract(const Duration(hours: 5)),
          readMinutes: 7,
          isPremium: true,
          seed: 3,
        ),
        Article(
          id: 'a5',
          image: 'assets/images/retraite_pension.jpg',
          title: 'Retraite : ce qui change pour les pensions au 1er avril',
          excerpt:
              'Revalorisation, minimum contributif, cumul emploi-retraite : le '
              'point sur les nouvelles règles.',
          body: _fakeBody,
          category: NewsCategory.retraite,
          author: 'Sophie Renaud',
          publishedAt: _now.subtract(const Duration(hours: 6, minutes: 15)),
          readMinutes: 4,
          seed: 6,
        ),
      ];

  @override
  List<Article> mostRead() => [
        Article(
          id: 'm1',
          image: 'assets/images/bourse_indices.jpg',
          title:
              'Dividendes 2025 : les 10 valeurs les plus généreuses du SBF 120',
          excerpt: 'Notre palmarès des rendements les plus élevés.',
          body: _fakeBody,
          category: NewsCategory.bourse,
          author: 'Julien Marchand',
          publishedAt: _now.subtract(const Duration(hours: 8)),
          readMinutes: 5,
          seed: 1,
        ),
        Article(
          id: 'm2',
          image: 'assets/images/placements_livret.jpg',
          title: 'Livret A : faut-il encore y laisser son épargne ?',
          excerpt: 'Le match face à l’assurance-vie et aux SCPI.',
          body: _fakeBody,
          category: NewsCategory.placements,
          author: 'Antoine Lévy',
          publishedAt: _now.subtract(const Duration(hours: 10)),
          readMinutes: 4,
          seed: 4,
        ),
        Article(
          id: 'm3',
          image: 'assets/images/immobilier_scpi.jpg',
          title: 'SCPI : le rendement moyen se stabilise autour de 4,5 %',
          excerpt: 'Les performances secteur par secteur.',
          body: _fakeBody,
          category: NewsCategory.immobilier,
          author: 'Sophie Renaud',
          publishedAt: _now.subtract(const Duration(hours: 12)),
          readMinutes: 6,
          isPremium: true,
          seed: 8,
        ),
      ];

  @override
  List<MarketQuote> markets() => const [
        MarketQuote(
          symbol: 'CAC 40',
          value: 8214.35,
          changePercent: 0.82,
          spark: [0.2, 0.35, 0.3, 0.5, 0.45, 0.62, 0.7, 0.88],
        ),
        MarketQuote(
          symbol: 'DAX',
          value: 18342.10,
          changePercent: 0.41,
          spark: [0.3, 0.28, 0.4, 0.38, 0.5, 0.48, 0.6, 0.66],
        ),
        MarketQuote(
          symbol: 'S&P 500',
          value: 5187.90,
          changePercent: -0.23,
          spark: [0.7, 0.66, 0.6, 0.62, 0.5, 0.52, 0.44, 0.4],
        ),
        MarketQuote(
          symbol: 'Or',
          value: 2172.40,
          changePercent: 1.15,
          spark: [0.25, 0.3, 0.42, 0.5, 0.58, 0.7, 0.8, 0.9],
        ),
        MarketQuote(
          symbol: 'Bitcoin',
          value: 67450.00,
          changePercent: -1.04,
          spark: [0.8, 0.72, 0.75, 0.6, 0.55, 0.5, 0.42, 0.38],
        ),
      ];

  @override
  List<NewsCategory> rubriques() => NewsCategory.values;

  @override
  List<Article> related(Article article) {
    final all = [featured(), ...latest(), ...mostRead()]
        .where((a) => a.id != article.id);
    final sameCategory = all.where((a) => a.category == article.category);
    final others = all.where((a) => a.category != article.category);
    return [...sameCategory, ...others].take(6).toList(growable: false);
  }
}
