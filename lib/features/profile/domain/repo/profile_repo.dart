import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

abstract class ProfileRepo {
  Future<Either<Failure, UserEntity>> getCurrentUser();

  Future<Either<Failure, Unit>> logoutUser();

  Future<Either<Failure, Unit>> saveUser(UserEntity user);
}
