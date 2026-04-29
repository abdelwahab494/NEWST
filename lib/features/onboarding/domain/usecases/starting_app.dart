import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class StartingAppUsecase extends Usecase<StartingEnum, NoParams> {
  final OnboardingRepo repo;

  StartingAppUsecase(this.repo);

  @override
  Future<Either<Failure, StartingEnum>> call(NoParams params) {
    return repo.starting();
  }
}
