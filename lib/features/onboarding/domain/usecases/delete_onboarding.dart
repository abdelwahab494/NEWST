import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class DeleteOnboardingUsecase extends Usecase<Unit, NoParams> {
  final OnboardingRepo repo;

  DeleteOnboardingUsecase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repo.deleteOnboardingBool();
  }
}
