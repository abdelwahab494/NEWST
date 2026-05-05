import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class LoginUserUseCase extends Usecase<Unit, LoginUserParams> {
  final UserRepo repo;

  LoginUserUseCase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(LoginUserParams params) {
    return repo.loginUser(email: params.email, password: params.password);
  }
}

class LoginUserParams {
  final String email;
  final String password;

  LoginUserParams({required this.email, required this.password});
}
