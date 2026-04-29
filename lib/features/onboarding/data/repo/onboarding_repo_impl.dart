import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class OnboardingRepoImpl implements OnboardingRepo {
  final OnboardingDatasource source;

  OnboardingRepoImpl(this.source);

  @override
  Future<Either<Failure, Unit>> deleteOnboardingBool() async {
    try {
      await source.deleteOnboadringBool();
      return Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to delete bool"));
    } catch (_) {
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> setOnboardingBool(bool value) async {
    try {
      await source.setOnboardingBool(value);
      return Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to set bool"));
    } catch (_) {
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, StartingEnum>> saveOnboarding() async {
    try {
      await source.setOnboardingBool(true);
      final bool isLoggedIn = await source.isLoggedIn();
      return Right(isLoggedIn ? StartingEnum.root : StartingEnum.login);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to save onboarding"));
    } catch (_) {
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, StartingEnum>> starting() async {
    try {
      debugPrint("9- Repo starting()");

      final onboarding = await source.getOnboardingBool();
      debugPrint("10- onboarding: $onboarding");

      final isLoggedIn = await source.isLoggedIn();
      debugPrint("11- isLoggedIn: $isLoggedIn");

      if (onboarding != true) {
        debugPrint("12- go onboarding");
        return const Right(StartingEnum.onboarding);
      }

      if (!isLoggedIn) {
        debugPrint("12- go login");
        return const Right(StartingEnum.login);
      }

      debugPrint("12- go root");
      return const Right(StartingEnum.root);
    } catch (e, s) {
      debugPrint("ERROR IN REPO: $e");
      debugPrintStack(stackTrace: s);
      return Left(UnExpectedFailure());
    }
  }
}
