import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

abstract class UserRepo {
  Future<Either<Failure, Unit>> loginUser({
    required String email,
    required String password,
  });

  Future<Either<Failure, Unit>> signUpUser({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failure, Unit>> logoutUser();
}
