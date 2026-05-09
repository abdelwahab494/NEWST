// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:newst/imports.dart';

class SaveProfileUserUsecase extends Usecase<Unit, SaveProfileUserParams> {
  final ProfileRepo repo;

  SaveProfileUserUsecase(this.repo);

  @override
  Future<Either<Failure, Unit>> call(SaveProfileUserParams params) {
    return repo.saveUser(params.user);
  }
}

class SaveProfileUserParams {
  final ImageActionsEnum? action;
  final UserEntity user;

  SaveProfileUserParams({required this.user,this.action});

  SaveProfileUserParams copyWith({
    ImageActionsEnum? action,
    UserEntity? user,
  }) {
    return SaveProfileUserParams(
      action: action ?? this.action,
      user: user ?? this.user,
    );
  }
}
