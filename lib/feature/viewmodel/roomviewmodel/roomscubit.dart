import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whats_app/feature/model/roommodel.dart';
import 'package:whats_app/feature/repository/data/remote/firebase/firebasefunctions.dart';
import 'package:whats_app/feature/viewmodel/roomviewmodel/roomstate.dart';

class Roomscubit extends Cubit<Roomstate> {
  Roomscubit() : super(Initialroomstat());
  List<Roommodel> rooms = [];

  Future<void> createroom(Roommodel) async {
    emit(Loadingcreatroomstat());

    try {
      await Firebasefunctions.creatrooms(Roommodel);
      emit(Sucssescreatroomstat());
    } catch (e) {
      emit(Errorcreatroomstat(messaage: e.toString()));
    }
  }

  Future<void> getroom() async {
    emit(Loadingetroomstat());
    try {
      rooms = await Firebasefunctions.getroom();
      emit(Sucssesetroomstat());
    } catch (e) {
      emit(Errorgetroomstat(messaage: e.toString()));
      print('some thing went rong$e.toString()');
    }
  }
}
