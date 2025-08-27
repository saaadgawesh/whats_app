import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/view/tabs/room/createRoom.dart';
import 'package:whats_app/feature/view/tabs/room/roomitem.dart';
import 'package:whats_app/feature/viewmodel/roomviewmodel/roomscubit.dart';
import 'package:whats_app/feature/viewmodel/roomviewmodel/roomstate.dart';

class Roomtab extends StatefulWidget {
  const Roomtab({super.key});

  @override
  State<Roomtab> createState() => _RoomState();
}

class _RoomState extends State<Roomtab> {
  var roomcubit = Roomscubit();

  @override
  void initState() {
    super.initState();
    roomcubit = Roomscubit()..getroom(); // انشاء الكيوبت واستدعاء البيانات
  }

  @override
  void dispose() {
    roomcubit.close(); // مهم جداً لتفادي memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: roomcubit,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Appcolor.greencolor,
          title: const Text('Rooms', style: TextStyle(fontSize: 24)),
          centerTitle: true,
        ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: BlocBuilder<Roomscubit, Roomstate>(
                  builder: (context, state) {
                    if (state is Loadingetroomstat) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Appcolor.greencolor,
                        ),
                      );
                    } else if (state is Errorgetroomstat) {
                      return const Center(child: Text('Something went wrong'));
                    } else {
                      return GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                            ),
                        itemCount: roomcubit.rooms.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Roomitem(roomcubit.rooms[index]);
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Appcolor.greencolor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.of(context)
                  .push(
                    MaterialPageRoute(builder: (context) => const createRoom()),
                  )
                  .then((_) => roomcubit.getroom()); // تحديث بعد الرجوع
            },
            child: Icon(Icons.add, color: Appcolor.whitecolor),
          ),
        ),
      ),
    );
  }
}
