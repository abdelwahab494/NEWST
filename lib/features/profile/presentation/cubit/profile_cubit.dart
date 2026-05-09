import 'package:newst/imports.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final SaveProfileUserUsecase saveProfileUserUsecase;
  final GetProfileUserUsecase getProfileUserUsecase;
  final LogOutUserUsecase logOutUserUsecase;
  final PickImageUsecase pickImageUsecase;

  ProfileCubit({
    required this.saveProfileUserUsecase,
    required this.getProfileUserUsecase,
    required this.logOutUserUsecase,
    required this.pickImageUsecase,
  }) : super(ProfileInitial());

  Future<void> getCurrentUser() async {
    final result = await getProfileUserUsecase(NoParams());

    result.fold(
      (failure) => emit(ProfileError("Failed To Load Profile Data")),
      (currentUser) => emit(ProfileLoaded(currentUser: currentUser)),
    );
  }

  Future<void> changeAvatar(SaveProfileUserParams params) async {
    if (params.action == null) return;

    if (params.action == ImageActionsEnum.delete) {
      final updatedParams = params.copyWith(
        user: params.user.copyWith(imagePath: null),
      );

      final saveResult = await saveProfileUserUsecase(updatedParams);

      saveResult.fold(
        (failure) => emit(const ProfileError("Failed To Remove Image!")),
        (_) {
          emit(const ProfileSuccess("Image Deleted Successfully"));
          emit(ProfileLoaded(currentUser: updatedParams.user));
        },
      );

      return;
    }

    final ImageSource source = switch (params.action!) {
      ImageActionsEnum.gallery => ImageSource.gallery,
      ImageActionsEnum.camera => ImageSource.camera,
      ImageActionsEnum.delete => throw UnimplementedError(),
    };

    final pickImageResult = await pickImageUsecase(PickImageParams(source));

    await pickImageResult.fold(
      (failure) async {
        emit(const ProfileError("Failed To Pick Image"));
      },
      (path) async {
        final updatedParams = params.copyWith(
          user: params.user.copyWith(imagePath: path),
        );

        final saveResult = await saveProfileUserUsecase(updatedParams);

        saveResult.fold(
          (failure) => emit(const ProfileError("Failed To Change Image!")),
          (_) {
            emit(const ProfileSuccess("Image Changes Successfully"));
            emit(ProfileLoaded(currentUser: updatedParams.user));
          },
        );
      },
    );
  }

  Future<void> logOut() async {
    final result = await logOutUserUsecase(NoParams());

    result.fold(
      (failure) => emit(const ProfileError("Failed To Log Out!")),
      (_) => emit(const ProfileSuccess("Logged Out Successfully")),
    );
  }

  Future<void> saveUserData(SaveProfileUserParams params) async {
    final saveResult = await saveProfileUserUsecase(params);

    saveResult.fold(
      (failure) {
        emit(ProfileError("Failed To Update Data"));
      },
      (_) {
        emit(ProfileSuccess("Changes Saved Successfully"));
        emit(ProfileLoaded(currentUser: params.user));
      },
    );
  }
}
