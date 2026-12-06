import 'package:firebase_auth/firebase_auth.dart';

class LayananAuth {
  final FirebaseAuth _firebase = FirebaseAuth.instance;

  Stream<User?> get statusPengguna => _firebase.authStateChanges();

  User? get penggunaSaatIni => _firebase.currentUser;

  Future<void> masuk(String email, String sandi) async {
    await _firebase.signInWithEmailAndPassword(email: email, password: sandi);
  }

  Future<void> daftar(String email, String sandi) async {
    await _firebase.createUserWithEmailAndPassword(
      email: email,
      password: sandi,
    );
  }

  Future<void> keluar() => _firebase.signOut();

  // Mengubah kode error Firebase menjadi pesan bahasa Indonesia
  static String terjemahkan(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email atau kata sandi salah';
      case 'invalid-email':
        return 'Format email tidak valid';
      case 'email-already-in-use':
        return 'Email ini sudah terdaftar';
      case 'weak-password':
        return 'Kata sandi terlalu lemah';
      case 'network-request-failed':
        return 'Tidak ada koneksi internet';
      case 'too-many-requests':
        return 'Terlalu banyak percobaan, coba lagi nanti';
      default:
        return e.message ?? 'Terjadi kesalahan, coba lagi';
    }
  }
}