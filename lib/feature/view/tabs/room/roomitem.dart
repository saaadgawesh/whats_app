// import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/model/roommodel.dart';

class Roomitem extends StatelessWidget {
  const Roomitem(this.room, {super.key});

  final Roommodel room;

  @override
  Widget build(BuildContext context) {
    // نجيب الـ category الخاصة بالـ room
    // final category = Categorymodel.categories.firstWhere(
    //   (element) => element.id == room.category,
    //   // orElse: () => Categorymodel.categories.first, // fallback لو مفيش category
    // );

    return Container(
      decoration: BoxDecoration(
        color: Appcolor.whitecolor,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // صورة الكاتيجوري
          Image.asset(
            'assets/sports.png', // بدلاً من sports.png
            height: 80,
            width: 80,
            color: Appcolor.greencolor,
          ),
          const SizedBox(height: 8),

          // اسم الروم
          Text(
            "     room.name,",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 6),

          // وصف الروم
          Text(
            "  room.description",
            style: TextStyle(fontSize: 13, color: Colors.grey[700]),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
