import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';

class defaulttextformfield extends StatefulWidget {
  defaulttextformfield(
    this.label, {
    super.key,
    required this.controller,
    required this.hinttext,
    this.validator,
    this.ispassword = false,
    this.prficon,
  });
  final TextEditingController controller;
  final Icon? prficon;
  final Widget label;
  final String hinttext;
  final String? Function(String?)? validator;
  bool ispassword;
  @override
  State<defaulttextformfield> createState() => _defaulttextformfieldState();
}

class _defaulttextformfieldState extends State<defaulttextformfield> {
  bool isobsecure = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 8, bottom: 8, left: 8, right: 8),
      decoration: BoxDecoration(
        color: Appcolor.whitecolor,
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
      child: TextFormField(
        obscureText: isobsecure,
        // obscureText: obsecure,
        validator: widget.validator,

        controller: widget.controller,
        decoration: InputDecoration(
          isDense: true,
          prefixIcon: widget.prficon,
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                isobsecure = !isobsecure;
              });
            },
            icon: Icon(
              isobsecure
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
            ),
          ),
          hintText: widget.hinttext,
          border: InputBorder.none,
        ),
      ),
    );
  }
}
