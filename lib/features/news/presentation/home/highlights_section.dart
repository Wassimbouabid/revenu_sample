part of '../home_page.dart';

class _HighlightsSection extends StatelessWidget {
  const _HighlightsSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, (List<Article>, bool)>(
      selector: (state) => (state.highlights, state.selectedCategory != null),
      builder: (context, data) {
        final (highlights, filtering) = data;
        if (filtering || highlights.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
        return SliverMainAxisGroup(
          slivers: [
            _SectionHeaderSliver(
              title: 'À la une',
              onSeeAll: () => context.pushSection('À la une', highlights),
            ),
            SliverToBoxAdapter(
              child: FeaturedCarousel(
                articles: highlights,
                onArticleTap: (article) => context.pushArticle(article),
              ),
            ),
          ],
        );
      },
    );
  }
}
