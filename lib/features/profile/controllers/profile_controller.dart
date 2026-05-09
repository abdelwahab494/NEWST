// import 'dart:io';
// import 'package:newst/imports.dart';

// class ProfileController extends ChangeNotifier {
//   String _name = "";
//   String _email = "";
//   String? _image;
//   final bool _isLoading = true;
//   Country? _country;

//   String get name => _name;
//   String get email => _email;
//   String? get image => _image;
//   bool get isLoading => _isLoading;
//   Country? get country => _country;

//   set name(String value) {
//     _name = value;
//     notifyListeners();
//   }

//   set email(String value) {
//     _email = value;
//     notifyListeners();
//   }

//   Future<void> loadProfileInfo() async {
//     // final user = getIt<UserRepo>();
//     // if (user != null) {
//     //   _name = user.name;
//     //   _email = user.email;
//     //   _image = user.imagePath;
//     //   _country = Country.parse(user.countryName ?? "");
//     // } else {
//     //   _name = "";
//     //   _email = "";
//     //   _image = null;
//     //   _country = null;
//     // }
//   }

//   Future<void> pickImage(BuildContext context, ImageSource source) async {
//     try {
//       final XFile? pickedImage = await ImagePicker().pickImage(source: source);
//       if (pickedImage == null) return;
//       final appDir = await getApplicationDocumentsDirectory();
//       final newFile = await File(
//         pickedImage.path,
//       ).copy("${appDir.path}/${pickedImage.name}");
//       // await PrefHelper.saveProfileImage(newFile.path);
//       if (!context.mounted) return;
//       context.showSuccess("Image Changed Successfully.");
//       _image = newFile.path;
//       notifyListeners();
//     } catch (e) {
//       if (!context.mounted) return;
//       context.showError("Faild to change Image!");
//     }
//   }

//   Future<void> clearProfileImage(BuildContext context) async {
//     // await PrefHelper.clearProfileImage();
//     if (!context.mounted) return;
//     context.showSuccess("Image Deleted Successfully.");
//     _image = null;
//     notifyListeners();
//   }

//   Future<void> selectImageActions(BuildContext context) async {
//     final ImageActionsEnum? result = await Dialogs.showImageSourceDialog(
//       context: context,
//       controller: this,
//     );
//     if (!context.mounted) return;
//     switch (result) {
//       case ImageActionsEnum.gallery:
//         await pickImage(context, ImageSource.gallery);
//         break;

//       case ImageActionsEnum.camera:
//         await pickImage(context, ImageSource.camera);
//         break;

//       case ImageActionsEnum.delete:
//         await clearProfileImage(context);
//         break;

//       default:
//         break;
//     }
//   }

//   Future<void> selectCountry(Country country) async {
//     _country = country;
//     await ProfileHelper.saveCountry(country);
//     notifyListeners();
//   }
// }
