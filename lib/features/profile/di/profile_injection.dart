import 'package:newst/imports.dart';

void profileInjection() {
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

  getIt.registerLazySingleton<ProfileDatasource>(
    () => ProfileHiveDatasource(
      userBox: getIt<Box<UserModel>>(instanceName: HiveHelper.userBoxName),
      sessionBox: getIt<Box<UserModel>>(
        instanceName: HiveHelper.sessionBoxName,
      ),
    ),
  );

  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepoImpl(getIt()));

  getIt.registerLazySingleton(() => SaveProfileUserUsecase(getIt()));
  getIt.registerLazySingleton(() => GetProfileUserUsecase(getIt()));
  getIt.registerLazySingleton(() => LogOutUserUsecase(getIt()));
  getIt.registerLazySingleton(() => PickImageUsecase());

  getIt.registerFactory(
    () => ProfileCubit(
      saveProfileUserUsecase: getIt(),
      getProfileUserUsecase: getIt(),
      logOutUserUsecase: getIt(),
      pickImageUsecase: getIt(),
    ),
  );
}
