import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

abstract class OnboardingRepo {
  Future<Either<Failure, Unit>> setOnboardingBool(bool value);

  Future<Either<Failure, Unit>> deleteOnboardingBool();

  Future<Either<Failure, StartingEnum>> saveOnboarding();

  Future<Either<Failure, StartingEnum>> starting();
}
