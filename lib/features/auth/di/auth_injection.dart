import 'package:newst/imports.dart';

void authInjection() {
  if (!getIt.isRegistered<Box<UserModel>>(
    instanceName: HiveHelper.userBoxName,
  )) {
    getIt.registerLazySingleton<Box<UserModel>>(
      () => HiveHelper.userBox,
      instanceName: HiveHelper.userBoxName,
    );
  }
  if (!getIt.isRegistered<Box<UserModel>>(
    instanceName: HiveHelper.sessionBoxName,
  )) {
    getIt.registerLazySingleton<Box<UserModel>>(
      () => HiveHelper.sessionBox,
      instanceName: HiveHelper.sessionBoxName,
    );
  }

  getIt.registerLazySingleton<AuthDatasource>(
    () => AuthHiveDatasource(
      userBox: getIt<Box<UserModel>>(instanceName: HiveHelper.userBoxName),
      sessionBox: getIt<Box<UserModel>>(
        instanceName: HiveHelper.sessionBoxName,
      ),
    ),
  );

  getIt.registerLazySingleton<UserRepo>(
    () => UserRepoImpl(getIt<AuthDatasource>()),
  );

  getIt.registerLazySingleton(() => LoginUserUseCase(getIt<UserRepo>()));
  getIt.registerLazySingleton(() => SignUpUserUseCase(getIt<UserRepo>()));
  getIt.registerLazySingleton(() => LogoutUserUseCase(getIt<UserRepo>()));

  getIt.registerFactory(
    () => AuthCubit(
      loginUserUseCase: getIt(),
      signUpUserUseCase: getIt(),
      logoutUserUseCase: getIt(),
    ),
  );
}
