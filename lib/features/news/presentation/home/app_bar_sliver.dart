part of '../home_page.dart';

class _AppBarSliver extends StatelessWidget {
  const _AppBarSliver();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeBloc, HomeState, String>(
      selector: (state) => state.dateLabel,
      builder: (_, dateLabel) => HomeSliverAppBar(dateLabel: dateLabel),
    );
  }
}
