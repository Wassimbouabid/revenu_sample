import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/section_header.dart';
import '../domain/article.dart';
import '../domain/market_quote.dart';
import '../domain/news_category.dart';
import 'bloc/home_bloc.dart';
import 'bloc/home_event.dart';
import 'bloc/home_state.dart';
import 'news_navigation.dart';
import 'widgets/article_list_tile.dart';
import 'widgets/featured_carousel.dart';
import 'widgets/home_skeleton.dart';
import 'widgets/home_sliver_app_bar.dart';
import 'widgets/market_ticker.dart';
import 'widgets/most_read_tile.dart';
import 'widgets/rubrique_chips.dart';

part 'home/app_bar_sliver.dart';
part 'home/home_body.dart';
part 'home/bottom_spacer.dart';
part 'home/ticker_sliver.dart';
part 'home/chips_sliver.dart';
part 'home/highlights_section.dart';
part 'home/latest_section.dart';
part 'home/most_read_section.dart';
part 'home/section_header_sliver.dart';
part 'home/error_sliver.dart';
part 'home/empty_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _onRefresh(BuildContext context) {
    final bloc = context.read<HomeBloc>()..add(const HomeRefreshed());
    return bloc.stream.firstWhere(
      (s) => s.status == HomeStatus.ready || s.status == HomeStatus.failure,
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      edgeOffset: HomeSliverAppBar.pinnedHeight,
      onRefresh: () => _onRefresh(context),
      child: const CustomScrollView(
        physics: BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          _AppBarSliver(),
          _HomeBody(),
        ],
      ),
    );
  }
}
