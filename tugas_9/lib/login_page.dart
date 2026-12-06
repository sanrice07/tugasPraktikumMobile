import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tugas_9/auth_service.dart';

class HalamanMasuk extends StatefulWidget {
  const HalamanMasuk({super.key});

  @override
  State<HalamanMasuk> createState() => _HalamanMasukState();
}

class _HalamanMasukState extends State<HalamanMasuk> {
  final _kunciForm = GlobalKey<FormState>();
  final _ctrlEmail = TextEditingController();
  final _ctrlSandi = TextEditingController();
  final _ctrlUlangSandi = TextEditingController();
  final _layanan = LayananAuth();

  bool _modeDaftar = false;
  bool _sedangMemuat = false;
  bool _sandiTersembunyi = true;

  @override
  void dispose() {
    _ctrlEmail.dispose();
    _ctrlSandi.dispose();
    _ctrlUlangSandi.dispose();
    super.dispose();
  }

  // ---------- Validasi input ----------
  String? _cekEmail(String? nilai) {
    final isi = (nilai ?? '').trim();
    if (isi.isEmpty) return 'Email wajib diisi';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(isi)) {
      return 'Format email belum benar';
    }
    return null;
  }

  String? _cekSandi(String? nilai) {
    final isi = nilai ?? '';
    if (isi.isEmpty) return 'Kata sandi wajib diisi';
    if (isi.length < 6) return 'Kata sandi minimal 6 karakter';
    return null;
  }

  String? _cekUlangSandi(String? nilai) {
    if (!_modeDaftar) return null;
    if ((nilai ?? '').isEmpty) return 'Ulangi kata sandi Anda';
    if (nilai != _ctrlSandi.text) return 'Kata sandi tidak sama';
    return null;
  }

  // ---------- Aksi ----------
  void _gantiMode() {
    setState(() {
      _modeDaftar = !_modeDaftar;
      _ctrlUlangSandi.clear();
    });
  }

  void _tampilkanPesan(String pesan) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  Future<void> _kirim() async {
    if (!(_kunciForm.currentState?.validate() ?? false)) return;

    setState(() => _sedangMemuat = true);

    final email = _ctrlEmail.text.trim();
    final sandi = _ctrlSandi.text;

    try {
      if (_modeDaftar) {
        await _layanan.daftar(email, sandi);
      } else {
        await _layanan.masuk(email, sandi);
      }
      // Jika berhasil, GerbangAuth otomatis pindah ke halaman beranda
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      _tampilkanPesan(LayananAuth.terjemahkan(e));
    } finally {
      if (mounted) setState(() => _sedangMemuat = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _kunciForm,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Icon(Icons.lock_person, size: 72, color: warna.primary),
                    const SizedBox(height: 12),
                    Text(
                      _modeDaftar ? 'Buat Akun Baru' : 'Selamat Datang',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _modeDaftar
                          ? 'Isi data di bawah untuk mendaftar'
                          : 'Masuk untuk melanjutkan',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),
                    TextFormField(
                      controller: _ctrlEmail,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                        border: OutlineInputBorder(),
                      ),
                      validator: _cekEmail,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _ctrlSandi,
                      obscureText: _sandiTersembunyi,
                      textInputAction: _modeDaftar
                          ? TextInputAction.next
                          : TextInputAction.done,
                      decoration: InputDecoration(
                        labelText: 'Kata sandi',
                        prefixIcon: const Icon(Icons.lock_outline),
                        border: const OutlineInputBorder(),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _sandiTersembunyi
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () => setState(
                            () => _sandiTersembunyi = !_sandiTersembunyi,
                          ),
                        ),
                      ),
                      validator: _cekSandi,
                      onFieldSubmitted: (_) {
                        if (!_modeDaftar && !_sedangMemuat) _kirim();
                      },
                    ),
                    if (_modeDaftar) ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _ctrlUlangSandi,
                        obscureText: _sandiTersembunyi,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          labelText: 'Ulangi kata sandi',
                          prefixIcon: Icon(Icons.lock_reset),
                          border: OutlineInputBorder(),
                        ),
                        validator: _cekUlangSandi,
                        onFieldSubmitted: (_) {
                          if (!_sedangMemuat) _kirim();
                        },
                      ),
                    ],
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _sedangMemuat ? null : _kirim,
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: _sedangMemuat
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(_modeDaftar ? 'Daftar' : 'Masuk'),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: _sedangMemuat ? null : _gantiMode,
                      child: Text(
                        _modeDaftar
                            ? 'Sudah punya akun? Masuk'
                            : 'Belum punya akun? Daftar',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}