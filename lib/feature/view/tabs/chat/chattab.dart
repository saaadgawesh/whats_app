import 'package:flutter/material.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/core/Reusablewidget/defaultlistview.dart';
import 'package:whats_app/core/Reusablewidget/defaulttextformfieldSearch.dart';
import 'package:whats_app/feature/view/tabs/chat/archivetab.dart';

class Chat extends StatelessWidget {
  const Chat({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = TextEditingController();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Appcolor.greencolor,
          title: Text('chat', style: TextStyle(fontSize: 25)),
          centerTitle: true,
          // leading: Icon(Icons.more_vert, size: 30),
          actions: [Text('edit')],
        ),
        body: Column(
          children: [
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.only(right: 10, left: 10),
              child: defaulttextformfieldsearch(
                controller: _controller,
                hinttext: 'search',
                suffixicon: Icon(Icons.search),
                // hintstyle: TextStyle(color: Appcolor.whitecolor),
              ),
            ),

            /// ✅ TabBar
            TabBar(
              dividerColor: Appcolor.transparentcolor,
              indicatorColor: Appcolor.blackcolor,
              labelColor: Appcolor.blackcolor,
              unselectedLabelColor: Appcolor.greencolor,
              tabs: const [
                Tab(text: "Chats"),

                Tab(text: "Status"),
                Tab(text: "Calls"),
              ],
            ),
            SizedBox(height: 25),
            Container(
              padding: EdgeInsets.only(right: 10, left: 10),
              child: GestureDetector(
                onTap:
                    () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => archivetab()),
                    ),
                child: Row(
                  children: [
                    Icon(Icons.archive, size: 30, color: Appcolor.greencolor),
                    SizedBox(width: 20),
                    Text('Archive', style: TextStyle(fontSize: 20)),
                  ],
                ),
              ),
            ),

            /// ✅ TabBarView مربوط مع TabBar
            Expanded(
              child: Container(
                padding: EdgeInsets.only(right: 10, left: 10),
                child: TabBarView(
                  children: [
                    Defaultlistview(),

                    Defaultlistview(),
                    Defaultlistview(),
                  ],
                ),
              ),
            ),
          ],
        ),
        drawer: Drawer(
          child: Container(
            width: 150,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.center, // يمين = end ، شمال = start
              children: const [
                DrawerHeader(child: Text("القائمة")),
                ListTile(
                  titleAlignment: ListTileTitleAlignment.center,
                  title: Text("العنصر 1"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
