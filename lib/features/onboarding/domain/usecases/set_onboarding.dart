import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class SetOnboardingUsecase extends Usecase<Unit, SetOnboardingParams> {
  final OnboardingRepo repo;

  SetOnboardingUsecase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(SetOnboardingParams params) {
    return repo.setOnboardingBool(params.onboardingBool);
  }
}

class SetOnboardingParams {
  final bool onboardingBool;

  SetOnboardingParams(this.onboardingBool);
}
