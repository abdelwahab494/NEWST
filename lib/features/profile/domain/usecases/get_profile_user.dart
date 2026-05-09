import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class GetProfileUserUsecase extends Usecase<UserEntity, NoParams> {
  final ProfileRepo repo;

  GetProfileUserUsecase(this.repo);

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) {
    return repo.getCurrentUser();
  }
}
