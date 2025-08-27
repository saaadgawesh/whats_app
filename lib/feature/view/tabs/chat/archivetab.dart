import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/core/Reusablewidget/defaultlistview.dart';

class archivetab extends StatelessWidget {
  const archivetab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.greencolor,
        title: Text('Archive', style: TextStyle(fontSize: 25)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          // Container(
          //   padding: EdgeInsets.only(left: 10, right: 10),
          //   height: 60,
          //   width: MediaQuery.sizeOf(context).width,
          //   color: Appcolor.greencolor,
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: const [],
          //   ),
          // ),
          Expanded(child: Defaultlistview()),
        ],
      ),
    );
  }
}
