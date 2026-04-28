import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class UserRepoImpl extends UserRepo {
  final AuthDatasource source;

  UserRepoImpl(this.source);

  @override
  Future<Either<Failure, Unit>> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final savedUser = await source.getUserByEmail(email);

      if (savedUser == null) {
        return Left(
          UserNotFoundFailure(message: "No user found. Please sign up first."),
        );
      }

      if (savedUser.password != password) {
        return Left(
          InvalidCredentialFailure(message: "Invalid Email or Password"),
        );
      }

      await source.loginUser(savedUser);
      return const Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to Sign In"));
    } catch (e) {
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> logoutUser() async {
    try {
      await source.logoutUser();
      return Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to Sign Out"));
    } catch (e) {
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> signUpUser({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final savedUser = await source.getUserByEmail(email);

      if (savedUser != null) {
        return Left(
          AlreadyRegisteredFailure(
            message: "Already Registered. Please sign in to proceed.",
          ),
        );
      }

      final newUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch,
        name: name,
        email: email,
        password: password,
      );

      await source.saveUser(newUser);
      await source.loginUser(newUser);
      return const Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to Sign Up"));
    } catch (e) {
      return Left(UnExpectedFailure());
    }
  }
}
