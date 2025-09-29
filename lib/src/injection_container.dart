import 'package:get_it/get_it.dart';
import 'features/home/data/home_repository_impl.dart';
import 'features/home/domain/home_repository.dart';
import 'features/home/presentation/cubit/home_cubit.dart';

final sl = GetIt.instance;

void setupDependencies() {
  // Repositories
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl());

  // Cubits
  sl.registerFactory<HomeCubit>(() => HomeCubit(sl()));
}
