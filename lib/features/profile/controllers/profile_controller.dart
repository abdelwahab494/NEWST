import 'dart:io';
import 'package:newst/imports.dart';

class ProfileController extends ChangeNotifier {
  late String _name;
  late String _quote;
  String? _image;
  final bool _isLoading = true;
  final TextEditingController _usernameC = TextEditingController();
  final TextEditingController _quoteC = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String get name => _name;
  String get quote => _quote;
  String? get image => _image;
  bool get isLoading => _isLoading;
  TextEditingController get usernameC => _usernameC;
  TextEditingController get quoteC => _quoteC;
  GlobalKey<FormState> get formKey => _formKey;

  @override
  void dispose() {
    super.dispose();
    _usernameC.dispose();
    _quoteC.dispose();
  }

  Future<void> pickImage(BuildContext context, ImageSource source) async {
    try {
      final XFile? pickedImage = await ImagePicker().pickImage(source: source);
      if (pickedImage == null) return;
      final appDir = await getApplicationDocumentsDirectory();
      final newFile = await File(
        pickedImage.path,
      ).copy("${appDir.path}/${pickedImage.name}");
      // await PrefHelper.saveProfileImage(newFile.path);
      if (!context.mounted) return;
      context.showSuccess("Image Changed Successfully.");
      _image = newFile.path;
      notifyListeners();
    } catch (e) {
      if (!context.mounted) return;
      context.showError("Faild to change Image!");
    }
  }

  Future<void> clearProfileImage(BuildContext context) async {
    // await PrefHelper.clearProfileImage();
    if (!context.mounted) return;
    context.showSuccess("Image Deleted Successfully.");
    _image = null;
    notifyListeners();
  }

  Future<void> selectImageActions(BuildContext context) async {
    final ImageActionsEnum? result = await Dialogs.showImageSourceDialog(
      context: context,
      controller: this,
    );
    if (!context.mounted) return;
    switch (result) {
      case ImageActionsEnum.gallery:
        await pickImage(context, ImageSource.gallery);
        break;

      case ImageActionsEnum.camera:
        await pickImage(context, ImageSource.camera);
        break;

      case ImageActionsEnum.delete:
        await clearProfileImage(context);
        break;

      default:
        break;
    }
  }
}
