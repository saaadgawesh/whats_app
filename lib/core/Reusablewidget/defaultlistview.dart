import 'package:flutter/material.dart';
import 'package:whats_app/feature/view/tabs/chat/chatpage.dart';

class Defaultlistview extends StatelessWidget {
  Defaultlistview({super.key});
  // bool isarchived = false;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      separatorBuilder: (BuildContext context, int index) {
        return Divider();
      },
      itemBuilder: (BuildContext context, int index) {
        return Container(
          height: 120,
          width: MediaQuery.sizeOf(context).width,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            // color: Appcolor.greycolor,
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage("assets/1.jpg"),
                radius: 45,
              ),
              SizedBox(width: 10),
              GestureDetector(
                onTap:
                    () => Navigator.of(
                      context,
                    ).pop(MaterialPageRoute(builder: (context) => Chatpage())),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Andrew Parker'),
                        SizedBox(width: 20),
                        Text('10/11/2025'),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.checklist_sharp),
                        Text('What kind of strategy is better?'),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 20),

              Icon(Icons.double_arrow),
            ],
          ),
        );
      },
    );
  }
}
