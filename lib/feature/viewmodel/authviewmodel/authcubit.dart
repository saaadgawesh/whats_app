import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app/feature/model/user_model.dart';
import 'package:whats_app/feature/repository/data/remote/firebase/firebasefunctions.dart';
import 'package:whats_app/feature/viewmodel/authviewmodel/authstat.dart';

class Authcubit extends Cubit<Authstat> {
  Authcubit() : super(Authinitialstate());
  UserModel? currentuser;
  void updateuser(UserModel user) {}

  Future<void> login({required String email, required String password}) async {
    emit(Loginloading());
    try {
      final UserModel = await Firebasefunctions.login(
        email: email,
        password: password,
      );

      emit(Loginsucces());
    } catch (error) {
      emit(Loginerorr());
    }
  }

  Future<void> Register({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(Registerloading());
    try {
      final currentuser = await Firebasefunctions.register(
        email: email,
        password: password,
        name: name,
      );

      emit(Registersucces());
    } catch (error) {
      emit(Registererror());
    }
  }
}
