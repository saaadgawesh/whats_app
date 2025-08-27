import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app/core/constant/appthem.dart';
import 'package:whats_app/feature/repository/data/remote/firebase/firebase_options.dart';
import 'package:whats_app/feature/view/tabs/presentationscreen/signin.dart';
import 'package:whats_app/feature/view/tabs/presentationscreen/signup.dart';
import 'package:whats_app/feature/viewmodel/authviewmodel/authcubit.dart';
import 'package:whats_app/homeScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Bloc.observer = AppBlocOserver();
  runApp(BlocProvider(create: (_) => Authcubit(), child: WhatsApp()));
}

class WhatsApp extends StatelessWidget {
  const WhatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homescreen(),
      theme: Apptextthem.themeData,
      themeMode: ThemeMode.light,
      routes: {
        Homescreen.routname: (_) => Homescreen(),
        Login.routname: (_) => Login(),
        Signup.routname: (_) => Signup(),
      },
    );
  }
}
