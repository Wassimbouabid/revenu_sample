import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/french_date.dart';
import '../../data/news_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required NewsRepository repository,
    DateTime Function()? clock,
    this.loadDelay = const Duration(milliseconds: 300),
  })  : _repository = repository,
        _clock = clock ?? DateTime.now,
        super(const HomeState()) {
    on<HomeStarted>(_onStarted);
    on<HomeRefreshed>(_onRefreshed);
    on<HomeRubriqueSelected>(_onRubriqueSelected);
  }

  final NewsRepository _repository;
  final DateTime Function() _clock;
  final Duration loadDelay;

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) {
    return _load(emit);
  }

  Future<void> _onRefreshed(HomeRefreshed event, Emitter<HomeState> emit) {
    return _load(emit);
  }

  void _onRubriqueSelected(
    HomeRubriqueSelected event,
    Emitter<HomeState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
  }

  Future<void> _load(Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading));

    await Future<void>.delayed(loadDelay);

    try {
      emit(
        state.copyWith(
          status: HomeStatus.ready,
          dateLabel: formatFrenchDate(_clock()),
          highlights: _repository.highlights(),
          latest: _repository.latest(),
          mostRead: _repository.mostRead(),
          markets: _repository.markets(),
          rubriques: _repository.rubriques(),
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }
}
