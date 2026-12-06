// Tes sederhana untuk memeriksa validasi input pada halaman login.
// Tes ini tidak memanggil Firebase, jadi aman dijalankan tanpa koneksi.

import 'package:flutter_test/flutter_test.dart';

// Aturan validasi yang sama dengan yang dipakai di halaman login
String? cekEmail(String? nilai) {
  final isi = (nilai ?? '').trim();
  if (isi.isEmpty) return 'Email wajib diisi';
  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(isi)) {
    return 'Format email belum benar';
  }
  return null;
}

String? cekSandi(String? nilai) {
  final isi = nilai ?? '';
  if (isi.isEmpty) return 'Kata sandi wajib diisi';
  if (isi.length < 6) return 'Kata sandi minimal 6 karakter';
  return null;
}

void main() {
  group('Validasi email', () {
    test('email kosong ditolak', () {
      expect(cekEmail(''), 'Email wajib diisi');
    });

    test('format email salah ditolak', () {
      expect(cekEmail('budi'), 'Format email belum benar');
    });

    test('email benar diterima', () {
      expect(cekEmail('budi@gmail.com'), null);
    });
  });

  group('Validasi kata sandi', () {
    test('kata sandi kosong ditolak', () {
      expect(cekSandi(''), 'Kata sandi wajib diisi');
    });

    test('kata sandi kurang dari 6 karakter ditolak', () {
      expect(cekSandi('12345'), 'Kata sandi minimal 6 karakter');
    });

    test('kata sandi 6 karakter atau lebih diterima', () {
      expect(cekSandi('123456'), null);
    });
  });
}