import '../domain/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  static const _bannerUrls = [
    'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=1600',
    'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=1600',
  ];

  static const _verticalCategoryUrls = [
    'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=1600',
    'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=1600',
    'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=1600',
  ];

  @override
  List<String> getBannerUrls() => _bannerUrls;

  @override
  List<String> getVerticalCategoryImageUrls() => _verticalCategoryUrls;
}
