import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';

class defaultfloatingactionbutton extends StatelessWidget {
  const defaultfloatingactionbutton({
    super.key,
    required this.floationactiontext,
    required this.onPressed,
  });
  final String floationactiontext;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      padding: EdgeInsets.only(top: 12, bottom: 12, left: 8, right: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(15)),
        color: Appcolor.whitecolor,
      ),

      width: MediaQuery.of(context).size.width,
      // height: ,
      child: FloatingActionButton(
        elevation: 0.0,
        backgroundColor: Appcolor.transparentcolor,
        focusColor: Appcolor.whitecolor,
        onPressed: onPressed,
        child: Text(floationactiontext, style: text.bodyMedium),
      ),
    );
  }
}
