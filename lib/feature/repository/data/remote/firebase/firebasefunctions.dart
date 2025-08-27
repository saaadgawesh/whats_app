import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:whats_app/feature/model/roommodel.dart';
import 'package:whats_app/feature/model/user_model.dart';

class Firebasefunctions {
  //for users
  static CollectionReference<UserModel> usercollectionref() => FirebaseFirestore
      .instance
      .collection('users')
      .withConverter<UserModel>(
        fromFirestore:
            (docsnapshot, _) => UserModel.fromJson(docsnapshot.data()!),
        toFirestore: (user, _) => user.toJson(),
      );
  static CollectionReference<Roommodel> getroomcollection = FirebaseFirestore
      .instance
      .collection('rooms')
      .withConverter<Roommodel>(
        fromFirestore: (snapshot, _) => Roommodel.fromjson(snapshot.data()!),
        toFirestore: (roommodel, _) => roommodel.tojson(),
      );

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    try {
      await usercollectionref()
          .doc(credential.user!.uid)
          .set(UserModel(id: credential.user!.uid, name: name, email: email));
    } catch (e) {
      print(e);
    }

    return UserModel(id: credential.user!.uid, name: name, email: email);
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return (await usercollectionref().doc(credential.user!.uid).get()).data()!;

    // print(credential.user!.uid);
  }

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
  }

  static Future<void> creatrooms(Roommodel) async {
    final docref = getroomcollection.doc();
    Roommodel.id = docref.id;
    return docref.set(Roommodel);
  }

  static Future<List<Roommodel>> getroom() async {
    return (await getroomcollection.get()).docs
        .map((snap) => snap.data())
        .toList();
  }
}
