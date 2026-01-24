import 'package:eyes/control/auth/states.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(InitialAuthState());

  final FirebaseAuth _auth = FirebaseAuth.instance;
  // for create account

  Future<void> createUsre(String email, String password) async {
    emit(LodingAuthState());
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      emit(SuccessAuthState());
    } catch (e) {
      emit(ErrorAuthState(e.toString()));
    }
  }

  //for login
  Future<void> LoginUser({
    required String email,
    required String password,
  }) async {
    emit(LodingAuthState());
    try {
      _auth.signInWithEmailAndPassword(email: email, password: password);
      emit(SuccessAuthState());
    } catch (e) {
      emit(ErrorAuthState(e.toString()));
    }
  }
}
