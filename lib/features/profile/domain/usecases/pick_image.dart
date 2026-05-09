import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:newst/imports.dart';

class PickImageUsecase extends Usecase<String, PickImageParams> {
  @override
  Future<Either<Failure, String>> call(PickImageParams params) async {
    try {
      final XFile? pickedImage = await ImagePicker().pickImage(
        source: params.source,
      );
      if (pickedImage == null) {
        return Left(PickImageFailure(message: "Failed To Pick Image"));
      }

      final appDir = await getApplicationDocumentsDirectory();
      final newFile = await File(
        pickedImage.path,
      ).copy("${appDir.path}/${pickedImage.name}");

      return Right(newFile.path);
    } catch (_) {
      return Left(PickImageFailure(message: "Failed To Pick Image"));
    }
  }
}

class PickImageParams {
  final ImageSource source;

  PickImageParams(this.source);
}
