part of '../home_page.dart';

class _ChipsSliver extends StatelessWidget {
  const _ChipsSliver();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.md),
        child: BlocSelector<HomeBloc, HomeState,
            (List<NewsCategory>, NewsCategory?)>(
          selector: (state) => (state.rubriques, state.selectedCategory),
          builder: (context, data) => RubriqueChips(
            rubriques: data.$1,
            selected: data.$2,
            onSelected: (value) =>
                context.read<HomeBloc>().add(HomeRubriqueSelected(value)),
          ),
        ),
      ),
    );
  }
}
