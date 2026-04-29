import 'package:newst/imports.dart';

void onboardingInjection() {
  if (!getIt.isRegistered<Box<dynamic>>(
    instanceName: HiveHelper.settingsBoxName,
  )) {
    getIt.registerLazySingleton<Box<dynamic>>(
      () => HiveHelper.settingsBox,
      instanceName: HiveHelper.settingsBoxName,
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

  getIt.registerLazySingleton<OnboardingDatasource>(
    () => OnboardingHiveDatasource(
      settingsBox: getIt<Box<dynamic>>(
        instanceName: HiveHelper.settingsBoxName,
      ),
      sessionBox: getIt<Box<UserModel>>(
        instanceName: HiveHelper.sessionBoxName,
      ),
    ),
  );

  getIt.registerLazySingleton<OnboardingRepo>(
    () => OnboardingRepoImpl(getIt<OnboardingDatasource>()),
  );

  getIt.registerLazySingleton(
    () => SaveOnboardingUsecase(getIt<OnboardingRepo>()),
  );
  getIt.registerLazySingleton(
    () => StartingAppUsecase(getIt<OnboardingRepo>()),
  );

  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(
      saveOnboardingUsecase: getIt(),
      startingAppUsecase: getIt(),
    ),
  );
}
