import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class LogoutUserUseCase extends Usecase<Unit, NoParams> {
  final UserRepo repo;

  LogoutUserUseCase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(NoParams params) {
    return repo.logoutUser();
  }
}
