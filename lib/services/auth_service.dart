import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<void> signIn(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(messageFor(e.code));
    }
  }

  Future<void> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(messageFor(e.code));
    }
  }

  Future<void> signOut() => _auth.signOut();

  static String messageFor(String code) => switch (code) {
    'invalid-email' => 'Format email tidak valid',
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' => 'Email atau Kata Sandi salah',
    'email-already-in-use' => 'Email sudah terdaftar. Silahkan masuk.',
    'weak-password' => 'Kata sandi minimal 6 karakter',
    'network-request-failed' =>
      'Tidak ada koneksi internet. Periksa jaringan anda',
    'too-many-requests' => 'Terlalu banyak percobaan. Coba lagi beberapa saat',
    'operation-not-allowed' => 'Metode masuk ini belum diaktifkan.',
    _ => 'Terjadi kesalahan. Coba lagi.',
  };
}
