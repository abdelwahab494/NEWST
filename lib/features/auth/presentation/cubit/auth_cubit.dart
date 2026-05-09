import 'package:newst/imports.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUserUseCase loginUserUseCase;
  final SignUpUserUseCase signUpUserUseCase;

  AuthCubit({
    required this.loginUserUseCase,
    required this.signUpUserUseCase,
  }) : super(AuthInitial());

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    final result = await signUpUserUseCase(
      SignUpUserParams(name: name, email: email, password: password),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthSuccess("Welcome $name")),
    );
  }

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());

    final result = await loginUserUseCase(
      LoginUserParams(email: email, password: password),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthSuccess("Welcome Back!")),
    );
  }
}
