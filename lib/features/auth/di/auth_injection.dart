import 'package:newst/imports.dart';

void authInjection() {
  getIt.registerLazySingleton<Box<UserModel>>(
    () => HiveHelper.userBox,
    instanceName: 'usersBox',
  );
  getIt.registerLazySingleton<Box<UserModel>>(
    () => HiveHelper.sessionBox,
    instanceName: 'sessionBox',
  );

  getIt.registerLazySingleton<AuthDatasource>(
    () => AuthHiveDatasource(
      userBox: getIt<Box<UserModel>>(instanceName: 'usersBox'),
      sessionBox: getIt<Box<UserModel>>(instanceName: 'sessionBox'),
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
