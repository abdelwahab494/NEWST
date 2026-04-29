import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class SaveOnboardingUsecase extends Usecase<StartingEnum, NoParams> {
  final OnboardingRepo repo;

  SaveOnboardingUsecase(this.repo);

  @override
  Future<Either<Failure, StartingEnum>> call(NoParams params) {
    return repo.saveOnboarding();
  }
}
