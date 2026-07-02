part of '../article_detail_page.dart';

class _RelatedSection extends StatelessWidget {
  const _RelatedSection({required this.related});

  final List<Article> related;

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sm)),
        const SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.page),
          sliver: SliverToBoxAdapter(
            child: SectionHeader(title: 'Sur le même thème'),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
        SliverToBoxAdapter(
          child: HorizontalListSection(
            height: 250,
            itemCount: related.length,
            itemBuilder: (context, i) => RelatedArticleCard(
              article: related[i],
              onTap: () => context.pushArticle(related[i]),
            ),
          ),
        ),
      ],
    );
  }
}
