sealed class Failure {
  final String? message;

  Failure({this.message});
}

class CacheFailure extends Failure {
  CacheFailure({super.message});
}

class ServerFailure extends Failure {
  ServerFailure({super.message});
}

class UnExpectedFailure extends Failure {
  UnExpectedFailure({super.message});
}

class InvalidCredentialFailure extends Failure {
  InvalidCredentialFailure({super.message});
}

class UserNotFoundFailure extends Failure {
  UserNotFoundFailure({super.message});
}

class AlreadyRegisteredFailure extends Failure {
  AlreadyRegisteredFailure({super.message});
}

class PickImageFailure extends Failure {
  PickImageFailure({super.message});
}
