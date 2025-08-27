import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:whats_app/core/Reusablewidget/defaultTextformfield.dart';
import 'package:whats_app/core/Reusablewidget/defaultfloatingactionbutton.dart';
import 'package:whats_app/core/Reusablewidget/hideloading.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/view/tabs/presentationscreen/signup.dart';
import 'package:whats_app/feature/viewmodel/authviewmodel/authstat.dart';
import 'package:whats_app/feature/viewmodel/authviewmodel/authcubit.dart';
import 'package:whats_app/homeScreen.dart';

class Login extends StatelessWidget {
  const Login({super.key});
  static const String routname = 'login';

  @override
  Widget build(BuildContext context) {
    final emailcontroller = TextEditingController();
    final passwordcontroller = TextEditingController();

    GlobalKey<FormState> formkey = GlobalKey<FormState>();
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: Appcolor.greencolor,
      appBar: AppBar(
        title: Text('Signin', style: text.titleLarge),
        centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.only(right: 10, left: 10, top: 100),
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome Back To your app', style: text.titleMedium),
                Text('Please sign in with your mail', style: text.titleSmall),
                SizedBox(height: 15),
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
                  ispassword: true,
                  hinttext: 'enter your password',
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty ||
                        value.length < 8) {
                      return 'password is required';
                    }
                  },
                ),
                Container(
                  alignment: Alignment.centerRight,
                  child: Text('Forgot password?', style: text.titleMedium),
                ),
                SizedBox(height: 20),
                BlocListener<Authcubit, Authstat>(
                  listener: (context, state) {
                    if (state is Loginloading) {
                      Center(
                        child: CircularProgressIndicator(
                          color: Appcolor.greencolor,
                        ),
                      );
                    } else if (state is Loginsucces) {
                      hideloading.hide(context);
                      Navigator.of(context).pushNamed(Homescreen.routname);
                    } else if (state is Loginerorr) {
                      hideloading.hide(context);
                      Fluttertoast.showToast(
                        msg: '${state.message}',
                        toastLength: Toast.LENGTH_SHORT,
                      );
                    }
                  },
                  child: defaultfloatingactionbutton(
                    floationactiontext: 'Signin',
                    onPressed: () {
                      if (formkey.currentState!.validate() == true) {
                        BlocProvider.of<Authcubit>(context).login(
                          email: emailcontroller.text,
                          password: passwordcontroller.text,
                        );
                        // Navigator.of(context).pushReplacement(
                        //   MaterialPageRoute(builder: (context) => Homescreen()),
                        // );
                      }
                    },
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  alignment: Alignment.center,
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    child: Text(
                      'Don’t have an account? Create Account',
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
