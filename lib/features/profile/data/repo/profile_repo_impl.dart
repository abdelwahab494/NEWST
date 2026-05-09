import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class ProfileRepoImpl implements ProfileRepo{
  final ProfileDatasource source;

  ProfileRepoImpl(this.source);

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      final UserModel? currentUser = await source.getCurrentUser();
      if (currentUser == null) {
        return Left(UserNotFoundFailure(message: "User is not Logged"));
      }
      return Right(currentUser.toEntity());
    } on CacheException {
      return Left(CacheFailure(message: "Failed to Get User Data"));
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
  Future<Either<Failure, Unit>> saveUser(UserEntity user) async {
    try {
      await source.saveUser(UserModel.fromEntity(user));
      return Right(unit);
    } on CacheException {
      return Left(CacheFailure(message: "Failed to Save User Data"));
    } catch (e) {
      return Left(UnExpectedFailure());
    }
  }
}
