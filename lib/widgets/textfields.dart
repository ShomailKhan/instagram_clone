import 'package:flutter/material.dart';
import 'package:instagram_clone/utils/colors.dart';

class TextfieldsLayout extends StatelessWidget {
  final TextEditingController ctrl;
  final String hintText;
  final TextInputType textInputType;
  final bool isPass;
  const TextfieldsLayout({
    super.key,
    required this.ctrl,
    required this.hintText,
    required this.textInputType,
    this.isPass = false,
  });

  @override
  Widget build(BuildContext context) {
    var borderLayout = OutlineInputBorder(
      borderSide: Divider.createBorderSide(context),
    );
    return TextField(
      controller: ctrl,
      decoration: InputDecoration(
        filled: true,
        fillColor: mobileSearchColor,
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey),
        focusedBorder: borderLayout,
        enabledBorder: borderLayout,
      ),
      keyboardType: textInputType,
      obscureText: isPass,
    );
  }
}
