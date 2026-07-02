import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/bottom_navigation/ds_bottom_navigation.dart';
import '../../../core/widgets/bottom_navigation/ds_bottom_navigation_item.dart';
import '../data/news_repository.dart';
import 'bloc/home_bloc.dart';
import 'bloc/home_event.dart';
import 'bloc/navigation_cubit.dart';
import 'home_page.dart';
import 'widgets/placeholder_tab.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  static const _items = <DSBottomNavigationItem>[
    DSBottomNavigationItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Accueil',
    ),
    DSBottomNavigationItem(
      icon: Icons.show_chart_outlined,
      activeIcon: Icons.show_chart,
      label: 'Bourse',
    ),
    DSBottomNavigationItem(
      icon: Icons.savings_outlined,
      activeIcon: Icons.savings,
      label: 'Placements',
    ),
    DSBottomNavigationItem(
      icon: Icons.bookmark_border,
      activeIcon: Icons.bookmark,
      label: 'Favoris',
    ),
    DSBottomNavigationItem(
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      label: 'Compte',
    ),
  ];

  static const double _navPaintHeight = 98;
  static const double _navBottomGap = 8;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final systemBottom = mq.padding.bottom;
    final reservedBottom = _navPaintHeight + _navBottomGap + systemBottom;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              HomeBloc(repository: context.read<NewsRepository>())
                ..add(const HomeStarted()),
        ),
        BlocProvider(create: (_) => NavigationCubit()),
      ],
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: MediaQuery(
                data: mq.copyWith(
                  padding: mq.padding.copyWith(bottom: reservedBottom),
                ),
                child: SafeArea(
                  bottom: false,
                  child: BlocBuilder<NavigationCubit, int>(
                    builder: (context, index) => IndexedStack(
                      index: index,
                      children: const [
                        HomePage(),
                        PlaceholderTab(title: 'Bourse', icon: Icons.show_chart),
                        PlaceholderTab(
                            title: 'Placements', icon: Icons.savings),
                        PlaceholderTab(title: 'Favoris', icon: Icons.bookmark),
                        PlaceholderTab(title: 'Mon compte', icon: Icons.person),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: systemBottom + _navBottomGap,
              child: BlocBuilder<NavigationCubit, int>(
                builder: (context, index) => DSBottomNavigation(
                  items: _items,
                  currentIndex: index,
                  onTap: context.read<NavigationCubit>().select,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
