part of 'home_cubit.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final List<String> banners;
  final List<String> verticalCategoryUrls;

  const HomeState({
    required this.isLoading,
    required this.banners,
    required this.verticalCategoryUrls,
  });

  const HomeState.loading()
    : isLoading = true,
      banners = const [],
      verticalCategoryUrls = const [];

  const HomeState.loaded({
    required List<String> banners,
    required List<String> verticalCategoryUrls,
  }) : isLoading = false,
       banners = banners,
       verticalCategoryUrls = verticalCategoryUrls;

  @override
  List<Object?> get props => [isLoading, banners, verticalCategoryUrls];
}
