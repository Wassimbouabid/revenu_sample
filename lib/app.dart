import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/news/data/news_repository.dart';
import 'features/news/presentation/home_shell.dart';

class LeRevenuApp extends StatelessWidget {
  const LeRevenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<NewsRepository>(
      create: (_) => const FakeNewsRepository(),
      child: MaterialApp(
        title: 'Le Revenu',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const HomeShell(),
      ),
    );
  }
}
