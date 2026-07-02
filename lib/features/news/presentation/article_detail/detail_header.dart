part of '../article_detail_page.dart';

class _DetailHeader extends StatelessWidget {
  const _DetailHeader({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: ArticleDetailBloc.expandedHeight,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      title: BlocSelector<ArticleDetailBloc, ArticleDetailState, bool>(
        selector: (state) => state.showTitle,
        builder: (context, showTitle) => AnimatedOpacity(
          opacity: showTitle ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Text(
            article.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          onPressed: () => showComingSoon(context),
          icon: const Icon(Icons.bookmark_border),
          tooltip: 'Enregistrer',
        ),
        IconButton(
          onPressed: () => showComingSoon(context),
          icon: const Icon(Icons.ios_share),
          tooltip: 'Partager',
        ),
      ],
      flexibleSpace: Builder(
        builder: (context) {
          final settings = context
              .dependOnInheritedWidgetOfExactType<FlexibleSpaceBarSettings>();
          var expandRatio = 1.0;
          if (settings != null) {
            final delta = settings.maxExtent - settings.minExtent;
            if (delta > 0) {
              expandRatio =
                  ((settings.currentExtent - settings.minExtent) / delta)
                      .clamp(0.0, 1.0);
            }
          }

          return FlexibleSpaceBar(
            collapseMode: CollapseMode.parallax,
            background: Opacity(
              opacity: expandRatio,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: articleHeroTag(article.id),
                    child: ArticleThumbnail(
                      category: article.category,
                      seed: article.seed,
                      image: article.image,
                      showIcon: false,
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x66000000),
                          Colors.transparent,
                          Color(0x22000000),
                        ],
                        stops: [0.0, 0.35, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
