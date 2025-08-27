import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app/core/Reusablewidget/defaulttextformfieldSearch.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/model/roommodel.dart';
import 'package:whats_app/feature/view/tabs/room/dropdownmenubutton.dart';
import 'package:whats_app/feature/viewmodel/roomviewmodel/roomscubit.dart';
import 'package:whats_app/feature/viewmodel/roomviewmodel/roomstate.dart';

class createRoom extends StatefulWidget {
  const createRoom({super.key});

  @override
  State<createRoom> createState() => _createRoomState();
}

class _createRoomState extends State<createRoom> {
  final formkey = GlobalKey<FormState>();
  final namecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();
  String? selectedcategory;
  final roomcubit = Roomscubit();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => roomcubit,
      child: Scaffold(
        // resizeToAvoidBottomInset: false,
        // extendBodyBehindAppBar: true,
        appBar: AppBar(
          backgroundColor: Appcolor.greencolor,
          title: Text('Create room', style: TextStyle(fontSize: 24)),
          centerTitle: true,
        ),
        body: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  // height: 600,
                  // width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: Appcolor.whitecolor),
                  child: Column(
                    children: [
                      Text('create new room'),
                      SizedBox(height: 20),
                      Image.asset(
                        'assets/room.png',
                        color: Appcolor.greencolor,
                      ),
                      SizedBox(height: 20),
                      defaulttextformfieldsearch(
                        validator: (value) {
                          if (value == null || value.length < 5) {
                            return 'can not be assigned name less than 5 charachter';
                          }
                        },
                        controller: namecontroller,
                        hinttext: 'enter room name',
                      ),
                      Defaultdropdownbutton(
                        oncategoryselected: (value) {
                          selectedcategory = value;
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 20),
                      defaulttextformfieldsearch(
                        validator: (value) {
                          if (value == null || value.length < 5) {
                            return 'can not be assigned desc less than 5 charachter';
                          }
                        },
                        controller: descriptioncontroller,
                        hinttext: 'enter desciption',
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 50,
                        child: BlocListener<Roomscubit, Roomstate>(
                          listener: (BuildContext context, Roomstate state) {
                            if (state is Loadingetroomstat) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      CircularProgressIndicator(
                                        color: Appcolor.greencolor,
                                      ),
                                      const SizedBox(width: 12),
                                      const Text("Loading rooms..."),
                                    ],
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            } else if (state is Errorgetroomstat) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Something went wrong"),
                                ),
                              );
                            }
                          },
                          // 👇 هنا لازم يكون فيه child
                          child: ElevatedButton(
                            onPressed: () {
                              if (formkey.currentState!.validate() == true) {
                                Navigator.of(context).pop();
                                roomcubit.createroom(
                                  Roommodel(
                                    name: namecontroller.text,
                                    description: descriptioncontroller.text,
                                    category: selectedcategory!,
                                  ),
                                );
                              }
                            },

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Appcolor.greencolor,
                            ),
                            child: const Text(
                              'Create',
                              style: TextStyle(
                                fontSize: 20,
                                color: Appcolor.blackcolor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
