import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';

class Status extends StatelessWidget {
  const Status({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.greencolor,
        title: Text('Status', style: TextStyle(fontSize: 25)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // الهيدر

          // المسافة البسيطة
          const SizedBox(height: 10),

          // التكست فيلد ياخد باقي الشاشة
          Expanded(
            child: TextFormField(
              expands: true,
              maxLines: null,
              minLines: null,
              decoration: InputDecoration(
                hintText: "اكتب حالتك هنا...",
                border: InputBorder.none,
                fillColor: Appcolor.whitecolor,
                filled: true,
                contentPadding: const EdgeInsets.all(20),
              ),
              style: const TextStyle(fontSize: 20),
            ),
          ),

          // الايكونات تحت
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Icon(Icons.delete, size: 35, color: Appcolor.redcolor),
                Icon(Icons.send, size: 35, color: Appcolor.greencolor),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
