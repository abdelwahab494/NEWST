import 'package:newst/imports.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.validator,
    required this.hint,
    required this.title,
    this.readOnly = false,
    this.fieldType = FieldTypeEnum.text,
  });
  final TextEditingController controller;
  final Function(String? value) validator;
  final String hint, title;
  final FieldTypeEnum fieldType;
  final bool readOnly;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.fieldType == FieldTypeEnum.password;
  }

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(widget.title, style: AppFonts.time16regular(context)),
        Gap(AppSizes.h8),
        TextFormField(
          controller: widget.controller,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) => widget.validator(value),
          obscureText: _obscureText,
          readOnly: widget.readOnly,
          decoration: InputDecoration(
            hintText: widget.hint,
            suffixIcon: widget.fieldType == FieldTypeEnum.password
                ? IconButton(
                    onPressed: _toggleVisibility,
                    color: AppColors.text3,
                    icon: Icon(
                      _obscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
