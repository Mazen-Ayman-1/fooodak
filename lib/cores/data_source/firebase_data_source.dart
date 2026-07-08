import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fooodak/feature/user_model/user_model.dart';

class FirebaseDataSource {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;


  Future<void> signUpWithEmailAndPassword(String email, String password, String name) async {
    try {
      UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      UserModel userModel = UserModel(
        email: email,
        name: name,
        favorites: '',
        id: userCredential.user!.uid.hashCode,

      );
      await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toMap());

    } catch (e) {
      throw e;
    }
  }
  Future<UserModel> signInWithEmailAndPassword(String email, String password) async {
    try {
      UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      DocumentSnapshot data = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();
      return UserModel.fromJson(data.data() as Map<String, dynamic>);
  }catch (e) {


      rethrow;
    }
}

}
