import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/view/tabs/chat/chattab.dart';
import 'package:whats_app/feature/view/tabs/profile/profiletab/profile.dart';
import 'package:whats_app/feature/view/tabs/room/roomtab.dart';
import 'package:whats_app/feature/view/tabs/status/status.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});
  static const String routname = 'homescreen';

  @override
  State<Homescreen> createState() => _HomescreenState();
}

int index = 0;

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    List<Widget> tabs = [Chat(), Roomtab(), Status(), profile()];
    return Scaffold(
      body: tabs[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        selectedItemColor: Appcolor.blackcolor,
        unselectedItemColor: Appcolor.whitecolor,
        backgroundColor: Appcolor.greencolor,
        type: BottomNavigationBarType.fixed,

        iconSize: 30,

        items: [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage("assets/btn/2.png")),
            label: 'chats',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage("assets/room.png")),
            label: 'room',
          ),

          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage("assets/btn/4.png")),
            label: 'status',
          ),

          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage("assets/btn/1.png")),
            label: ' profile',
          ),
        ],
      ),
    );
  }
}
