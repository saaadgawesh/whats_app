import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';

class defaultcontainer extends StatelessWidget {
  final text;

  const defaultcontainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: EdgeInsets.only(top: 20),
      alignment: Alignment.center,
      height: 35,
      width: 75,
      decoration: BoxDecoration(
        // color: Appcolor.whitecolor,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(),
      ),
      child: Text(
        '${text}',
        style: TextStyle(fontSize: 20, color: Appcolor.blackcolor),
      ),
    );
  }
}
