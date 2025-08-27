import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';

class Settingitem extends StatelessWidget {
  const Settingitem({super.key, required this.child, required this.text});
  final String text;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 25, left: 25),
      decoration: BoxDecoration(color: Appcolor.whitecolor),
      height: 85,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [child, Text('${text}'), Icon(Icons.arrow_forward_ios)],
      ),
    );
  }
}
