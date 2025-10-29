part of 'init_dependencies.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  serviceLocator.registerLazySingleton<Dio>(() => DioFactory.create());
  _initAuth();
  _initHome();
}

void _initHome() {
  serviceLocator
    ..registerLazySingleton(() => HomeApiService(serviceLocator()))
    ..registerFactory(
      () => HomeRemoteDataSource(homeApiService: serviceLocator()),
    )
    ..registerFactory(
      () => HomeRepo(homeRemoteDataSource: serviceLocator()),
    )
    ..registerLazySingleton(() => HomeCubit(repository: serviceLocator()));
}



_initAuth() {


}
