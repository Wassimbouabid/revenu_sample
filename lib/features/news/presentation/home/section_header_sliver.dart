part of '../home_page.dart';

class _SectionHeaderSliver extends StatelessWidget {
  const _SectionHeaderSliver({required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.xl,
        AppSpacing.page,
        AppSpacing.md,
      ),
      sliver: SliverToBoxAdapter(
        child: SectionHeader(title: title, onSeeAll: onSeeAll),
      ),
    );
  }
}
