import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fooodak/cores/data_source/firebase_data_source.dart';
import 'package:fooodak/feature/auth/cubit/state.dart';

class AuthCubt extends Cubit<AuthState>{
  AuthCubt(super.initialState);
  final FirebaseDataSource _firebaseDataSource = FirebaseDataSource();
  Future<void> signUpWithEmailAndPassword(String email, String password, String name) async {
    emit(AuthLoading());
    try {
      await _firebaseDataSource.signUpWithEmailAndPassword(email, password, name);
      emit(AuthSingUpSuccess('Sing up success'));
    }catch (e) {
      emit(AuthError(e.toString()));

    }
  }
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    emit(AuthLoading());
    try{
      await _firebaseDataSource.signInWithEmailAndPassword(email, password);
      emit(AuthLoginSuccess('Login success'));
    }catch (e) {
      emit(AuthError(e.toString()));
    }

}

}