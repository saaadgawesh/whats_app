import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';

class defaulttextformfieldsearch extends StatelessWidget {
  defaulttextformfieldsearch({
    super.key,
    required this.controller,
    required this.hinttext,
    this.suffixicon,
    this.validator,
  });
  final TextEditingController controller;
  final String hinttext;
  final Widget? suffixicon;
  String? Function(String?)? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        fillColor: Appcolor.greencolor,
        filled: true,
        suffixIcon: suffixicon,

        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(15),
        ),
        hintText: hinttext,
        hintStyle: TextStyle(color: Appcolor.blackcolor),
      ),
    );
  }
}
