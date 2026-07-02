part of '../home_page.dart';

class _MostReadSection extends StatelessWidget {
  const _MostReadSection();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, (List<Article>, bool)>(
      selector: (state) => (state.mostRead, state.selectedCategory != null),
      builder: (context, data) {
        final (mostRead, filtering) = data;
        if (filtering || mostRead.isEmpty) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
        return SliverMainAxisGroup(
          slivers: [
            _SectionHeaderSliver(
              title: 'Les plus lus',
              onSeeAll: () => context.pushSection('Les plus lus', mostRead),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
              sliver: SliverList.separated(
                itemCount: mostRead.length,
                separatorBuilder: (_, _) => const Divider(),
                itemBuilder: (context, i) => MostReadTile(
                  rank: i + 1,
                  article: mostRead[i],
                  onTap: () => context.pushArticle(mostRead[i]),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
