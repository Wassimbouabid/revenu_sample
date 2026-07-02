part of '../home_page.dart';

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.page, vertical: 40),
      child: Center(
        child: Text(
          'Aucun article dans cette rubrique pour le moment.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.inkSoft),
        ),
      ),
    );
  }
}
