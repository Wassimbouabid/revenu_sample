part of '../home_page.dart';

class _LatestSection extends StatelessWidget {
  const _LatestSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, (List<Article>, NewsCategory?)>(
      selector: (state) => (state.latest, state.selectedCategory),
      builder: (context, data) {
        final (latest, selected) = data;
        final filtering = selected != null;
        final articles = filtering
            ? latest
                .where((a) => a.category == selected)
                .toList(growable: false)
            : latest;

        return SliverMainAxisGroup(
          slivers: [
            _SectionHeaderSliver(
              title: filtering ? selected.label : 'Dernières actualités',
              onSeeAll: filtering
                  ? null
                  : () => context.pushSection(
                        'Dernières actualités',
                        context.read<HomeBloc>().state.allNews,
                      ),
            ),
            if (articles.isEmpty)
              const SliverToBoxAdapter(child: _EmptyState())
            else
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.page),
                sliver: SliverList.separated(
                  itemCount: articles.length,
                  separatorBuilder: (_, _) => const Divider(),
                  itemBuilder: (context, i) => ArticleListTile(
                    article: articles[i],
                    onTap: () => context.pushArticle(articles[i]),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
