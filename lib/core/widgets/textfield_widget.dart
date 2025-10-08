import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:winclub/constants/colors.dart';
import 'package:winclub/constants/font_family.dart';

class TextFieldWidget extends StatelessWidget {
  final SvgPicture? icon;
  final String? hint;
  final String? errorText;
  final bool isObscure;
  final bool isIcon;
  final TextInputType? inputType;
  final TextEditingController textController;
  final EdgeInsets padding;
  final Color hintColor;
  final Color iconColor;
  final FocusNode? focusNode;
  final ValueChanged? onFieldSubmitted;
  final ValueChanged? onChanged;
  final bool autoFocus;
  final TextInputAction? inputAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: TextFormField(
        controller: textController,
        focusNode: focusNode,
        onFieldSubmitted: onFieldSubmitted,
        onChanged: onChanged,
        autofocus: autoFocus,
        textInputAction: inputAction,
        obscureText: this.isObscure,
        keyboardType: this.inputType,
        style: TextStyle(
            fontFamily: FontFamily.notoSans,
            color: Colors.white,
            fontWeight: FontWeight.w400,
            fontSize: 14.0),
        decoration: InputDecoration(
            hintText: this.hint,
            hintStyle: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: hintColor),
            contentPadding:
                const EdgeInsets.symmetric(vertical: 15.0, horizontal: 12.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide:
                  BorderSide(color: AppConstantsColor.mainColor, width: 1.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide:
                  BorderSide(color: AppConstantsColor.mainColor, width: 1.0),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide:
                  BorderSide(color: AppConstantsColor.mainColor, width: 1.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide:
                  BorderSide(color: AppConstantsColor.mainColor, width: 1.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6.0),
              borderSide:
                  BorderSide(color: AppConstantsColor.mainColor, width: 1.0),
            ),
            errorText: errorText,
            errorStyle: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: Colors.redAccent),
            fillColor: Colors.black,
            filled: true,
            counterText: '',
            prefixIcon: Padding(
              padding: EdgeInsets.symmetric(vertical: 15.0),
              child: this.isIcon ? this.icon : null,
            )),
      ),
    );
  }

  const TextFieldWidget({
    Key? key,
    this.icon,
    required this.errorText,
    required this.textController,
    this.inputType,
    this.hint,
    this.isObscure = false,
    this.isIcon = true,
    this.padding = const EdgeInsets.all(0),
    this.hintColor = Colors.white,
    this.iconColor = Colors.grey,
    this.focusNode,
    this.onFieldSubmitted,
    this.onChanged,
    this.autoFocus = false,
    this.inputAction,
  }) : super(key: key);
}
