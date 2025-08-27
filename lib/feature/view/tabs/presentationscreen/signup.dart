import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:whats_app/core/Reusablewidget/defaultTextformfield.dart';
import 'package:whats_app/core/Reusablewidget/defaultfloatingactionbutton.dart';
import 'package:whats_app/core/Reusablewidget/hideloading.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/view/tabs/presentationscreen/signin.dart';
import 'package:whats_app/feature/viewmodel/authviewmodel/authstat.dart';
import 'package:whats_app/feature/viewmodel/authviewmodel/authcubit.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});
  static const String routname = 'register';

  @override
  Widget build(BuildContext context) {
    final namecontroller = TextEditingController();
    final mobilecontroller = TextEditingController();
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();

    GlobalKey<FormState> formkey = GlobalKey<FormState>();
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Appcolor.greencolor,
      appBar: AppBar(
        title: Text('SignUp', style: text.titleLarge),
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Full Name', style: text.titleMedium),
                defaulttextformfield(
                  Icon(Icons.add_ic_call_outlined),
                  controller: namecontroller,
                  hinttext: 'enter your full name',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'name is required';
                    }
                  },
                ),
                SizedBox(height: 20),
                Text('Mobile Number', style: text.titleMedium),
                defaulttextformfield(
                  Icon(Icons.add_ic_call_outlined),
                  controller: mobilecontroller,
                  hinttext: 'enter your mobile no.',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'mobile no is reqired';
                    }
                  },
                ),
                SizedBox(height: 20),
                Text('E-mail address', style: text.titleMedium),
                defaulttextformfield(
                  Icon(Icons.add_ic_call_outlined),
                  controller: emailcontroller,
                  hinttext: 'enter your email address',
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty ||
                        !value.contains('@')) {
                      return 'email address is required';
                    }
                  },
                ),
                SizedBox(height: 20),
                Text('Password', style: text.titleMedium),
                defaulttextformfield(
                  Icon(Icons.add_ic_call_outlined),
                  controller: passwordcontroller,
                  hinttext: 'enter your password',
                  ispassword: true,
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty ||
                        value.length < 8) {
                      return 'password is required';
                    }
                  },
                ),
                SizedBox(height: 20),
                BlocListener<Authcubit, Authstat>(
                  listener: (context, state) {
                    if (state is Registerloading) {
                      Center(
                        child: CircularProgressIndicator(
                          color: Appcolor.greencolor,
                        ),
                      );
                    } else if (state is Registersucces) {
                      hideloading.hide(context);
                      Navigator.of(context).pushNamed(Login.routname);
                    } else if (state is Registererror) {
                      hideloading.hide(context);
                      Fluttertoast.showToast(
                        msg: '${state.message}',
                        toastLength: Toast.LENGTH_SHORT,
                      );
                    }
                  },
                  child: defaultfloatingactionbutton(
                    floationactiontext: 'SignUp',
                    onPressed: () {
                      if (formkey.currentState!.validate()) {
                        BlocProvider.of<Authcubit>(context).Register(
                          name: namecontroller.text,
                          email: emailcontroller.text,
                          password: passwordcontroller.text,
                        );
                        // Navigator.of(context).pushReplacement(
                        //   MaterialPageRoute(builder: (context) => Login()),
                        // );
                      }
                    },
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: Text(
                      ' Have an account? Signin !',
                      style: text.titleMedium,
                    ),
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
