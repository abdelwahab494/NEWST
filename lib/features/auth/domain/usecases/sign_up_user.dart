import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class SignUpUserUseCase extends Usecase<Unit, SignUpUserParams> {
  final UserRepo repo;

  SignUpUserUseCase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(SignUpUserParams params) {
    return repo.signUpUser(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }
}

class SignUpUserParams {
  final String name;
  final String email;
  final String password;

  SignUpUserParams({
    required this.name,
    required this.email,
    required this.password,
  });
}
