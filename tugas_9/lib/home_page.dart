import 'package:flutter/material.dart';
import 'package:tugas_9/auth_service.dart';

class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({super.key});

  Future<void> _konfirmasiKeluar(BuildContext context) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );

    if (yakin == true) {
      await LayananAuth().keluar();
    }
  }

  String _formatTanggal(DateTime? waktu) {
    if (waktu == null) return '-';
    return '${waktu.day}/${waktu.month}/${waktu.year}';
  }

  @override
  Widget build(BuildContext context) {
    final pengguna = LayananAuth().penggunaSaatIni;
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () => _konfirmasiKeluar(context),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: warna.primaryContainer,
                    child: Icon(Icons.person, size: 44, color: warna.primary),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Selamat datang!',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(pengguna?.email ?? 'Pengguna'),
                  const SizedBox(height: 12),
                  Text(
                    'Akun dibuat: ${_formatTanggal(pengguna?.metadata.creationTime)}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}