part of '../home_page.dart';

class _TickerSliver extends StatelessWidget {
  const _TickerSliver();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: AppSpacing.md),
        child: BlocSelector<HomeBloc, HomeState, List<MarketQuote>>(
          selector: (state) => state.markets,
          builder: (_, markets) => MarketTicker(quotes: markets),
        ),
      ),
    );
  }
}
