part of '../article_detail_page.dart';

class _ArticleDetailView extends StatelessWidget {
  const _ArticleDetailView();

  @override
  Widget build(BuildContext context) {
    final state = context.read<ArticleDetailBloc>().state;

    return Scaffold(
      body: NotificationListener<ScrollUpdateNotification>(
        onNotification: (notification) {
          final bloc = context.read<ArticleDetailBloc>();
          final shouldShow =
              notification.metrics.pixels > ArticleDetailBloc.titleRevealOffset;
          if (shouldShow != bloc.state.showTitle) {
            bloc.add(ArticleDetailScrolled(notification.metrics.pixels));
          }
          return false;
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            _DetailHeader(article: state.article),
            SliverToBoxAdapter(child: _DetailBody(article: state.article)),
            if (state.related.isNotEmpty)
              _RelatedSection(related: state.related),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxl)),
          ],
        ),
      ),
    );
  }
}
