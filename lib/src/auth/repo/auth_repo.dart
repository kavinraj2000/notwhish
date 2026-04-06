import 'package:firebase_auth/firebase_auth.dart';
import 'package:logger/logger.dart';

class Authrepo {
  final log = Logger();
  final FirebaseAuth _firebaseauth = FirebaseAuth.instance;

  Future<User?> signin(String email, String password) async {
    try {
      final response = await _firebaseauth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return response.user;
    } catch (_) {
      throw Exception();
    }
  }

  Future<User?> login(String email, String password) async {
    try {
      final response = await _firebaseauth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      log.d('login:${response.user}');
      return response.user;
    } catch (_) {
      throw Exception();
    }
  }

  Future<void> logout() async {
    await _firebaseauth.signOut();
  }
}
