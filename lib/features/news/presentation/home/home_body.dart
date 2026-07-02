part of '../home_page.dart';

class _HomeBody extends StatelessWidget {
  const _HomeBody();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, HomeStatus>(
      selector: (state) => state.status,
      builder: (context, status) => switch (status) {
        HomeStatus.initial ||
        HomeStatus.loading =>
          const SliverToBoxAdapter(child: HomeSkeleton()),
        HomeStatus.failure => const _ErrorSliver(),
        HomeStatus.ready => const SliverMainAxisGroup(
            slivers: [
              _TickerSliver(),
              _ChipsSliver(),
              _HighlightsSection(),
              _LatestSection(),
              _MostReadSection(),
              _BottomSpacer(),
            ],
          ),
      },
    );
  }
}
