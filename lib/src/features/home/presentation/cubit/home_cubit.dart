import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/home_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;
  HomeCubit(this.repository) : super(const HomeState.loading());

  void loadHome() {
    final banners = repository.getBannerUrls();
    final vertical = repository.getVerticalCategoryImageUrls();
    emit(HomeState.loaded(banners: banners, verticalCategoryUrls: vertical));
  }
}
