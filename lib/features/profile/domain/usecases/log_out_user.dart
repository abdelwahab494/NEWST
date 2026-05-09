import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class LogOutUserUsecase extends Usecase<Unit, NoParams> {
  final ProfileRepo repo;

  LogOutUserUsecase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repo.logoutUser();
  }
}
